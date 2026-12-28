import * as React from "react";
import { fireEvent, render, screen, waitFor } from "@testing-library/react";
import { afterEach, describe, expect, it, vi } from "vitest";
import { AdminLoginForm } from "@/components/admin/AdminLoginForm";
import { AdminResetPasswordForm } from "@/components/admin/AdminResetPasswordForm";
import * as supabaseClientModule from "@/lib/supabase/client";
import * as adminSetupServiceModule from "@/services/admin-setup.service";
import {
  AdminSetupService,
  type AdminSetupRepository,
} from "@/services/admin-setup.service";
import * as authServiceModule from "@/services/auth.service";
import { AuthGuardError } from "@/services/auth.service";

const routerPushMock = vi.fn();
const routerRefreshMock = vi.fn();
const revalidatePathMock = vi.fn();

vi.mock("next/navigation", () => ({
  useRouter: () => ({ push: routerPushMock, refresh: routerRefreshMock }),
}));

vi.mock("next/cache", () => ({
  revalidatePath: (...args: unknown[]) => revalidatePathMock(...args),
}));

const VALID_SETUP_SECRET = "iskra-super-secret-bootstrap-2026-xyz";
const TEST_NETWORK_SALT = "iskra-test-network-salt-secret-32chars!!";

class InMemoryAdminSetupRepository implements AdminSetupRepository {
  readonly authUsersByEmail = new Map<
    string,
    { id: string; email: string; password: string; confirmed: boolean }
  >();
  readonly profiles = new Map<
    string,
    { id: string; role: string; displayName: string; isActive: boolean }
  >();
  readonly auditLogs: Array<{
    adminId: string;
    action: string;
    entityType: string;
    emailDomain: string;
    authUserCreated: boolean;
  }> = [];
  private readonly rateCounts = new Map<string, number>();

  async countActiveAdmins(): Promise<number> {
    let count = 0;
    for (const p of this.profiles.values()) {
      if (p.role === "admin" && p.isActive) count += 1;
    }
    return count;
  }

  async consumeRateLimit(
    scope: string,
    bucketKey: string,
    _windowSeconds: number,
    maxRequests: number
  ) {
    const key = `${scope}:${bucketKey}`;
    const next = (this.rateCounts.get(key) ?? 0) + 1;
    this.rateCounts.set(key, next);
    return {
      allowed: next <= maxRequests,
      retryAfterSeconds: 900,
    };
  }

  async createOrUpdateBootstrapAuthUser(params: {
    readonly email: string;
    readonly password: string;
  }) {
    const existing = this.authUsersByEmail.get(params.email);
    if (existing) {
      existing.password = params.password;
      existing.confirmed = true;
      return { userId: existing.id, created: false };
    }
    const id = `00000000-0000-4000-8000-${String(this.authUsersByEmail.size + 1).padStart(12, "0")}`;
    this.authUsersByEmail.set(params.email, {
      id,
      email: params.email,
      password: params.password,
      confirmed: true,
    });
    return { userId: id, created: true };
  }

  async upsertActiveAdminProfile(params: {
    readonly userId: string;
    readonly displayName: string;
  }) {
    this.profiles.set(params.userId, {
      id: params.userId,
      role: "admin",
      displayName: params.displayName,
      isActive: true,
    });
  }

  async deactivateProfile(userId: string) {
    const existing = this.profiles.get(userId);
    if (existing) {
      existing.isActive = false;
    }
  }

  async recordBootstrapAuditLog(params: {
    readonly adminId: string;
    readonly emailDomain: string;
    readonly authUserCreated: boolean;
  }) {
    this.auditLogs.push({
      adminId: params.adminId,
      action: "admin_bootstrap_created",
      entityType: "profile",
      emailDomain: params.emailDomain,
      authUserCreated: params.authUserCreated,
    });
  }
}

function createSetupHarness(setupSecret?: string) {
  const repository = new InMemoryAdminSetupRepository();
  const service = new AdminSetupService({
    repository,
    setupSecret,
    networkSaltSecret: TEST_NETWORK_SALT,
  });
  return { repository, service };
}

function makeSetupRequest(body: unknown, ip = "203.0.113.50"): Request {
  return new Request("http://localhost:3000/api/admin/setup", {
    method: "POST",
    headers: {
      "Content-Type": "application/json",
      "x-forwarded-for": ip,
    },
    body: JSON.stringify(body),
  });
}

describe("ISKRA v4.6 — Acesso Administrativo Online (/admin/setup + /admin/login)", () => {
  afterEach(() => {
    routerPushMock.mockReset();
    routerRefreshMock.mockReset();
    revalidatePathMock.mockReset();
    vi.restoreAllMocks();
  });

  it("1. Bloqueia POST /api/admin/setup com HTTP 404 quando ISKRA_ADMIN_SETUP_SECRET não está definida", async () => {
    const { service } = createSetupHarness(undefined);
    vi.spyOn(
      adminSetupServiceModule,
      "createProductionAdminSetupService"
    ).mockReturnValue(service);

    const { POST } = await import("@/app/api/admin/setup/route");
    const res = await POST(
      makeSetupRequest({
        email: "admin@iskra.art.br",
        password: "SenhaForte2026!!",
        confirmPassword: "SenhaForte2026!!",
        setupSecret: VALID_SETUP_SECRET,
      })
    );
    expect(res.status).toBe(404);
    expect(await service.isBootstrapAvailable()).toBe(false);
  });

  it("2. Rejeita código de ativação incorreto com HTTP 403 e aplica rate limit (HTTP 429) após excesso de tentativas", async () => {
    const { service } = createSetupHarness(VALID_SETUP_SECRET);
    vi.spyOn(
      adminSetupServiceModule,
      "createProductionAdminSetupService"
    ).mockReturnValue(service);

    const { POST } = await import("@/app/api/admin/setup/route");

    for (let i = 1; i <= 5; i++) {
      const res = await POST(
        makeSetupRequest(
          {
            email: "admin@iskra.art.br",
            password: "SenhaForte2026!!",
            confirmPassword: "SenhaForte2026!!",
            setupSecret: `codigo-errado-tentativa-${i}`,
          },
          "203.0.113.51"
        )
      );
      expect(res.status).toBe(403);
    }

    // 6ª tentativa na mesma rede -> 429 RATE_LIMITED com Retry-After
    const limitedRes = await POST(
      makeSetupRequest(
        {
          email: "admin@iskra.art.br",
          password: "SenhaForte2026!!",
          confirmPassword: "SenhaForte2026!!",
          setupSecret: VALID_SETUP_SECRET,
        },
        "203.0.113.51"
      )
    );
    expect(limitedRes.status).toBe(429);
    expect(limitedRes.headers.get("retry-after")).toBeTruthy();
  });

  it("3. Rejeita senha fraca (< 12 caracteres), confirmação divergente e e-mail inválido com HTTP 400", async () => {
    const { service } = createSetupHarness(VALID_SETUP_SECRET);
    vi.spyOn(
      adminSetupServiceModule,
      "createProductionAdminSetupService"
    ).mockReturnValue(service);

    const { POST } = await import("@/app/api/admin/setup/route");

    // Senha curta (< 12)
    const weakRes = await POST(
      makeSetupRequest(
        {
          email: "admin@iskra.art.br",
          password: "curta",
          confirmPassword: "curta",
          setupSecret: VALID_SETUP_SECRET,
        },
        "203.0.113.52"
      )
    );
    expect(weakRes.status).toBe(400);

    // E-mail inválido
    const badEmailRes = await POST(
      makeSetupRequest(
        {
          email: "nao-e-email",
          password: "SenhaForte2026!!",
          confirmPassword: "SenhaForte2026!!",
          setupSecret: VALID_SETUP_SECRET,
        },
        "203.0.113.53"
      )
    );
    expect(badEmailRes.status).toBe(400);

    // Confirmação divergente
    const mismatchRes = await POST(
      makeSetupRequest(
        {
          email: "admin@iskra.art.br",
          password: "SenhaForte2026!!",
          confirmPassword: "OutraSenha2026!!",
          setupSecret: VALID_SETUP_SECRET,
        },
        "203.0.113.54"
      )
    );
    expect(mismatchRes.status).toBe(400);
  });

  it("4 e 5. Primeiro bootstrap ativa admin + grava admin_audit_logs sem vazar senha/segredo e bloqueia permanentemente (404) qualquer 2ª chamada", async () => {
    const { service, repository } = createSetupHarness(VALID_SETUP_SECRET);
    vi.spyOn(
      adminSetupServiceModule,
      "createProductionAdminSetupService"
    ).mockReturnValue(service);

    expect(await service.isBootstrapAvailable()).toBe(true);

    const { POST } = await import("@/app/api/admin/setup/route");
    const secretPassword = "MinhaSenhaUltraForte2026!";

    const firstRes = await POST(
      makeSetupRequest(
        {
          email: "  Admin@ISKRA.art.br ",
          password: secretPassword,
          confirmPassword: secretPassword,
          setupSecret: VALID_SETUP_SECRET,
        },
        "203.0.113.55"
      )
    );
    expect(firstRes.status).toBe(201);
    const firstRaw = await firstRes.text();
    expect(firstRaw).not.toContain(secretPassword);
    expect(firstRaw).not.toContain(VALID_SETUP_SECRET);
    expect(JSON.parse(firstRaw)).toEqual({
      ok: true,
      email: "admin@iskra.art.br",
    });

    // Perfil ativo como admin e trilha em admin_audit_logs limpa
    expect(await repository.countActiveAdmins()).toBe(1);
    expect(repository.auditLogs).toHaveLength(1);
    expect(repository.auditLogs[0]).toMatchObject({
      action: "admin_bootstrap_created",
      entityType: "profile",
      emailDomain: "iskra.art.br",
      authUserCreated: true,
    });
    const serializedAudit = JSON.stringify(repository.auditLogs);
    expect(serializedAudit).not.toContain(secretPassword);
    expect(serializedAudit).not.toContain(VALID_SETUP_SECRET);

    // Bootstrap agora permanentemente indisponível
    expect(await service.isBootstrapAvailable()).toBe(false);

    // 2ª chamada mesmo com segredo válido -> 404 permanente
    const secondRes = await POST(
      makeSetupRequest(
        {
          email: "outro@iskra.art.br",
          password: "OutraSenhaForte2026!",
          confirmPassword: "OutraSenhaForte2026!",
          setupSecret: VALID_SETUP_SECRET,
        },
        "203.0.113.56"
      )
    );
    expect(secondRes.status).toBe(404);
    expect(await repository.countActiveAdmins()).toBe(1);
  });

  it("6. /admin/login autentica por e-mail/senha, valida perfil staff ativo, mostra link de setup só quando elegível e mantém proteção requireStaffRole nas rotas /api/admin/*", async () => {
    const signInWithPassword = vi.fn();
    const signOut = vi.fn().mockResolvedValue({ error: null });
    const maybeSingle = vi.fn();

    vi.spyOn(
      supabaseClientModule,
      "createSupabaseBrowserClient"
    ).mockReturnValue({
      auth: { signInWithPassword, signOut },
      from: () => ({
        select: () => ({
          eq: () => ({
            maybeSingle,
          }),
        }),
      }),
    } as unknown as ReturnType<
      typeof supabaseClientModule.createSupabaseBrowserClient
    >);

    // 6a. Link de primeiro acesso visível quando bootstrapAvailable=true
    const { rerender } = render(
      <AdminLoginForm supabaseConfigured bootstrapAvailable />
    );
    expect(
      screen.getByRole("link", {
        name: /Primeiro acesso\? Configurar administrador/i,
      })
    ).toHaveAttribute("href", "/admin/setup");

    // 6b. Link oculto quando já existe admin (bootstrapAvailable=false)
    rerender(<AdminLoginForm supabaseConfigured bootstrapAvailable={false} />);
    expect(
      screen.queryByRole("link", {
        name: /Primeiro acesso\? Configurar administrador/i,
      })
    ).not.toBeInTheDocument();

    const emailInput = screen.getByLabelText(/E-mail da equipe/i);
    const passwordInput = screen.getByLabelText(/^Senha$/i);
    const submitBtn = screen.getByRole("button", { name: /Entrar no painel/i });

    // 6c. Conta sem perfil staff ativo -> faz signOut e mostra alerta claro
    signInWithPassword.mockResolvedValueOnce({
      data: { user: { id: "user-sem-perfil" } },
      error: null,
    });
    maybeSingle.mockResolvedValueOnce({ data: null, error: null });

    fireEvent.change(emailInput, { target: { value: "visitante@iskra.art.br" } });
    fireEvent.change(passwordInput, { target: { value: "SenhaValida2026!" } });
    fireEvent.click(submitBtn);

    await waitFor(() => {
      expect(screen.getByRole("alert")).toHaveTextContent(
        /não possui permissão administrativa ativa/i
      );
    });
    expect(signOut).toHaveBeenCalledTimes(1);
    expect(routerPushMock).not.toHaveBeenCalled();

    // 6d. Conta com perfil admin ativo -> redireciona para /admin
    signInWithPassword.mockResolvedValueOnce({
      data: { user: { id: "admin-1" } },
      error: null,
    });
    maybeSingle.mockResolvedValueOnce({
      data: { role: "admin", is_active: true },
      error: null,
    });

    fireEvent.change(emailInput, { target: { value: "admin@iskra.art.br" } });
    fireEvent.change(passwordInput, { target: { value: "SenhaForte2026!!" } });
    fireEvent.click(submitBtn);

    await waitFor(() => {
      expect(routerPushMock).toHaveBeenCalledWith("/admin");
    });

    // 6e. Rotas /api/admin/* permanecem protegidas por requireStaffRole
    vi.spyOn(authServiceModule, "requireStaffRole").mockRejectedValueOnce(
      new AuthGuardError("UNAUTHENTICATED", "Autenticação obrigatória.")
    );
    const { GET: adminQrGet } = await import(
      "@/app/api/admin/qr-templates/route"
    );
    const protectedRes = await adminQrGet();
    expect(protectedRes.status).toBe(401);
  });

  it("7. Recuperação tradicional de senha: 'Esqueci minha senha' em /admin/login envia redirectTo para /admin/reset-password e AdminResetPasswordForm absorve #access_token + redefine senha", async () => {
    const resetPasswordForEmail = vi.fn().mockResolvedValue({
      data: {},
      error: null,
    });
    const setSession = vi.fn().mockResolvedValue({ data: {}, error: null });
    const updateUser = vi.fn().mockResolvedValue({ data: {}, error: null });
    const signOut = vi.fn().mockResolvedValue({ error: null });
    const onAuthStateChange = vi.fn().mockReturnValue({
      data: { subscription: { unsubscribe: vi.fn() } },
    });

    vi.spyOn(
      supabaseClientModule,
      "createSupabaseBrowserClient"
    ).mockReturnValue({
      auth: {
        resetPasswordForEmail,
        setSession,
        updateUser,
        signOut,
        onAuthStateChange,
        getSession: vi.fn().mockResolvedValue({ data: { session: null } }),
      },
    } as never);

    // 7a. Modo "Esqueci minha senha" em AdminLoginForm
    const { unmount } = render(
      <AdminLoginForm supabaseConfigured passwordResetCompleted />
    );
    expect(screen.getByRole("status")).toHaveTextContent(
      /Senha redefinida com sucesso/i
    );

    fireEvent.click(
      screen.getByRole("button", { name: /Esqueci minha senha/i })
    );
    fireEvent.change(screen.getByLabelText(/E-mail da equipe/i), {
      target: { value: "contato.wesleyrodriguesp@gmail.com" },
    });
    fireEvent.click(
      screen.getByRole("button", { name: /Enviar link de redefinição/i })
    );

    await waitFor(() => {
      expect(resetPasswordForEmail).toHaveBeenCalledWith(
        "contato.wesleyrodriguesp@gmail.com",
        {
          redirectTo: expect.stringMatching(/\/admin\/reset-password$/),
        }
      );
    });
    expect(
      screen.getByText(/Se o e-mail informado estiver vinculado/i)
    ).toBeInTheDocument();
    unmount();

    // 7b. AdminResetPasswordForm absorve #access_token + #refresh_token + type=recovery
    window.history.replaceState(
      null,
      "",
      "/admin/reset-password#access_token=tok-abc&refresh_token=ref-xyz&type=recovery"
    );

    render(<AdminResetPasswordForm supabaseConfigured />);

    await waitFor(() => {
      expect(setSession).toHaveBeenCalledWith({
        access_token: "tok-abc",
        refresh_token: "ref-xyz",
      });
    });

    const newPwd = await screen.findByLabelText(/^Nova senha/i);
    const confirmPwd = screen.getByLabelText(/Confirmar nova senha/i);
    const saveBtn = screen.getByRole("button", { name: /Salvar nova senha/i });

    // Rejeita senha curta
    fireEvent.change(newPwd, { target: { value: "curta123" } });
    fireEvent.change(confirmPwd, { target: { value: "curta123" } });
    fireEvent.click(saveBtn);
    expect(screen.getByRole("alert")).toHaveTextContent(/pelo menos 10/i);
    expect(updateUser).not.toHaveBeenCalled();

    // Rejeita confirmação divergente
    fireEvent.change(newPwd, { target: { value: "SenhaNovaForte2026!" } });
    fireEvent.change(confirmPwd, { target: { value: "OutraSenha2026!" } });
    fireEvent.click(saveBtn);
    expect(screen.getByRole("alert")).toHaveTextContent(/não confere/i);

    // Aceita senha válida, encerra sessão temporária e redireciona para /admin/login?reset=ok
    fireEvent.change(confirmPwd, { target: { value: "SenhaNovaForte2026!" } });
    fireEvent.click(saveBtn);

    await waitFor(() => {
      expect(updateUser).toHaveBeenCalledWith({
        password: "SenhaNovaForte2026!",
      });
      expect(signOut).toHaveBeenCalledTimes(1);
      expect(routerPushMock).toHaveBeenCalledWith("/admin/login?reset=ok");
    });
  });
});
