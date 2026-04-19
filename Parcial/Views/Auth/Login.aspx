<%@ Page Language="vb" AutoEventWireup="false" CodeBehind="Login.aspx.vb" Inherits="Parcial.Views.Auth.Login" %>

<!DOCTYPE html>
<html lang="es">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Iniciar Sesión — SGI Distribuidora San Martín</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <style>
        :root {
            --background: 0 0% 100%;
            --foreground: 222.2 84% 4.9%;
            --card: 0 0% 100%;
            --primary: 211 80% 30%; /* dark blue */
            --primary-foreground: 210 40% 98%;
            --secondary: 210 40% 96.1%;
            --accent: 24.6 95% 53.1%; /* orange */
            --accent-foreground: 210 40% 98%;
            --destructive: 0 84.2% 60.2%;
            --border: 214.3 31.8% 91.4%;
            --input: 214.3 31.8% 91.4%;
            --header-bg: 215 85% 15%; /* darker blue for header */
            --header-foreground: 210 40% 98%;
        }

        .bg-secondary { background-color: hsl(var(--secondary)); }
        .bg-header-bg { background-color: hsl(var(--header-bg)); }
        .text-header-foreground { color: hsl(var(--header-foreground)); }
        .border-accent { border-color: hsl(var(--accent)); }
        .bg-accent { background-color: hsl(var(--accent)); }
        .text-accent-foreground { color: hsl(var(--accent-foreground)); }
        .text-accent { color: hsl(var(--accent)); }
        .bg-card { background-color: hsl(var(--card)); }
        .border-border { border-color: hsl(var(--border)); }
        .bg-primary { background-color: hsl(var(--primary)); }
        .text-primary-foreground { color: hsl(var(--primary-foreground)); }
        .text-foreground { color: hsl(var(--foreground)); }
        .border-destructive { border-color: hsl(var(--destructive)); }
        .text-destructive { color: hsl(var(--destructive)); }
        .bg-input { background-color: hsl(var(--input)); }
        .border-input { border-color: hsl(var(--input)); }
        .bg-background { background-color: hsl(var(--background)); }
        .text-primary { color: hsl(var(--primary)); }
        .hover\:bg-primary\/90:hover { background-color: hsl(var(--primary) / 0.9); }
    </style>
</head>
<body class="min-h-screen bg-secondary flex flex-col font-sans">
    <form id="form1" runat="server" class="flex-1 flex flex-col">
        <!-- Header corporativo -->
        <header class="bg-header-bg text-header-foreground border-b-4 border-accent">
            <div class="flex items-center justify-between px-4 py-2">
                <div class="flex items-center gap-3">
                    <div class="bg-accent p-1.5 rounded-sm">
                        <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" class="text-accent-foreground"><path d="M21 8a2 2 0 0 0-1-1.73l-7-4a2 2 0 0 0-2 0l-7 4A2 2 0 0 0 3 8v8a2 2 0 0 0 1 1.73l7 4a2 2 0 0 0 2 0l7-4A2 2 0 0 0 21 16Z"/><path d="m3.3 7 8.7 5 8.7-5"/><path d="M12 22V12"/></svg>
                    </div>
                    <div>
                        <div class="text-base font-bold tracking-wide">DISTRIBUIDORA SAN MARTÍN S.A.</div>
                        <div class="text-[11px] opacity-80">Sistema de Gestión de Inventario v2.4.1</div>
                    </div>
                </div>
                <div class="text-xs opacity-80">Portal de Acceso Corporativo</div>
            </div>
        </header>

        <main class="flex-1 flex items-center justify-center p-6">
            <div class="w-full max-w-4xl grid md:grid-cols-2 gap-0 bg-card border border-border shadow-md rounded-sm overflow-hidden">
                <!-- Panel izquierdo informativo -->
                <div class="bg-primary text-primary-foreground p-8 hidden md:flex flex-col justify-between">
                    <div>
                        <svg xmlns="http://www.w3.org/2000/svg" width="40" height="40" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" class="text-accent mb-4"><path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10"/><path d="m9 12 2 2 4-4"/></svg>
                        <h2 class="text-xl font-bold mb-2">Acceso restringido</h2>
                        <p class="text-sm opacity-90 leading-relaxed">
                            Este sistema es de uso exclusivo del personal autorizado de Distribuidora San
                            Martín S.A. Toda actividad es registrada y auditada conforme al Política de
                            Seguridad Informática vigente.
                        </p>
                    </div>
                    <div class="text-[11px] opacity-75 border-t border-white/20 pt-4 mt-6 space-y-1">
                        <div>Servidor de autenticación: AUTH-SRV-01</div>
                        <div>Dominio: DISTSANMARTIN.LOCAL</div>
                        <div>Versión cliente: 2.4.1 (build 20260317)</div>
                    </div>
                </div>

                <!-- Formulario -->
                <div class="p-8">
                    <div class="border-b border-border pb-3 mb-5">
                        <h1 class="text-lg font-semibold text-foreground">Iniciar sesión</h1>
                        <p class="text-xs text-gray-500 mt-0.5">
                            Ingrese sus credenciales para continuar
                        </p>
                    </div>

                    <asp:Panel ID="pnlError" runat="server" Visible="false" CssClass="mb-4 border border-destructive/40 bg-destructive/10 text-destructive text-xs p-2.5 rounded-sm flex items-start gap-2" style="background-color: #fee2e2; border-color: #f87171;">
                        <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" class="shrink-0 mt-0.5"><circle cx="12" cy="12" r="10"/><line x1="12" x2="12" y1="8" y2="12"/><line x1="12" x2="12.01" y1="16" y2="16"/></svg>
                        <asp:Label ID="lblError" runat="server" Text=""></asp:Label>
                    </asp:Panel>

                    <div class="space-y-4">
                        <div>
                            <label class="text-xs font-semibold text-foreground block mb-1">
                                Usuario <span class="text-destructive">*</span>
                            </label>
                            <div class="flex">
                                <span class="inline-flex items-center px-2.5 border border-r-0 border-input bg-secondary text-gray-400 rounded-l-sm">
                                    <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M19 21v-2a4 4 0 0 0-4-4H9a4 4 0 0 0-4 4v2"/><circle cx="12" cy="7" r="4"/></svg>
                                </span>
                                <asp:TextBox ID="txtUsuario" runat="server" CssClass="flex-1 border border-input bg-background px-2 py-1.5 text-sm rounded-r-sm focus:outline-none focus:ring-1 focus:ring-primary" placeholder="usuario.dominio" AutoCompleteType="Disabled"></asp:TextBox>
                            </div>
                            <asp:RequiredFieldValidator ID="rfvUsuario" runat="server" ControlToValidate="txtUsuario" Display="Dynamic" CssClass="text-[11px] text-destructive mt-1 block" style="color: #ef4444;" ErrorMessage="⚠ El campo Usuario es obligatorio."></asp:RequiredFieldValidator>
                        </div>

                        <div>
                            <label class="text-xs font-semibold text-foreground block mb-1">
                                Contraseña <span class="text-destructive">*</span>
                            </label>
                            <div class="flex">
                                <span class="inline-flex items-center px-2.5 border border-r-0 border-input bg-secondary text-gray-400 rounded-l-sm">
                                    <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect width="18" height="11" x="3" y="11" rx="2" ry="2"/><path d="M7 11V7a5 5 0 0 1 10 0v4"/></svg>
                                </span>
                                <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" CssClass="flex-1 border border-input bg-background px-2 py-1.5 text-sm rounded-r-sm focus:outline-none focus:ring-1 focus:ring-primary" placeholder="••••••••" AutoCompleteType="Disabled"></asp:TextBox>
                            </div>
                            <asp:RequiredFieldValidator ID="rfvPassword" runat="server" ControlToValidate="txtPassword" Display="Dynamic" CssClass="text-[11px] text-destructive mt-1 block" style="color: #ef4444;" ErrorMessage="⚠ El campo Contraseña es obligatorio."></asp:RequiredFieldValidator>
                        </div>

                        <div class="flex items-center justify-between text-xs">
                            <label class="flex items-center gap-1.5 text-foreground">
                                <asp:CheckBox ID="chkRecordar" runat="server" CssClass="h-3.5 w-3.5" />
                                Recordar usuario
                            </label>
                            <button type="button" class="text-primary hover:underline" onclick="alert('Contacte al administrador: ext. 4501')">
                                ¿Olvidó su contraseña?
                            </button>
                        </div>

                        <asp:Button ID="btnLogin" runat="server" Text="INGRESAR AL SISTEMA" CssClass="w-full bg-primary text-primary-foreground py-2 text-sm font-semibold rounded-sm hover:bg-primary/90 transition-colors cursor-pointer" />
                    </div>

                    <!-- Credenciales demo -->
                    <div class="mt-6 border border-dashed border-border bg-secondary p-3 rounded-sm" style="background-color: #f8fafc;">
                        <div class="text-[10px] uppercase font-semibold text-gray-500 tracking-wider mb-2">
                            Credenciales de Demostración
                        </div>
                        <div class="space-y-1 text-[11px]">
                            <asp:LinkButton ID="btnDemo1" runat="server" CausesValidation="false" OnClick="BtnDemo1_Click" CssClass="w-full flex items-center justify-between text-left px-2 py-1 hover:bg-gray-200 rounded-sm transition-colors text-black no-underline block">
                                <span class="font-mono text-foreground">cmendez / bodega2026</span>
                                <span class="capitalize text-primary font-medium">bodeguero</span>
                            </asp:LinkButton>
                            <asp:LinkButton ID="btnDemo2" runat="server" CausesValidation="false" OnClick="BtnDemo2_Click" CssClass="w-full flex items-center justify-between text-left px-2 py-1 hover:bg-gray-200 rounded-sm transition-colors text-black no-underline block">
                                <span class="font-mono text-foreground">atorres / super2026</span>
                                <span class="capitalize text-primary font-medium">supervisor</span>
                            </asp:LinkButton>
                            <asp:LinkButton ID="btnDemo3" runat="server" CausesValidation="false" OnClick="BtnDemo3_Click" CssClass="w-full flex items-center justify-between text-left px-2 py-1 hover:bg-gray-200 rounded-sm transition-colors text-black no-underline block">
                                <span class="font-mono text-foreground">rsalinas / admin2026</span>
                                <span class="capitalize text-primary font-medium">gerente</span>
                            </asp:LinkButton>
                        </div>
                    </div>
                </div>
            </div>
        </main>

        <footer class="border-t border-border bg-card px-4 py-2 text-[10px] text-gray-500 flex justify-between">
            <span>© 2026 Distribuidora San Martín S.A. — Sistema interno autorizado</span>
            <span>Soporte técnico: soporte@distsanmartin.local | ext. 4500</span>
        </footer>
    </form>
</body>
</html>
