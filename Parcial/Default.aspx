<%@ Page Title="Inicio" Language="VB" MasterPageFile="~/Site.Master" AutoEventWireup="false" CodeBehind="Default.aspx.vb" Inherits="Parcial._Default" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    
    <!-- Panel de Resumen General -->
    <div class="mb-6 bg-white border border-[#dde1e6] shadow-sm rounded-sm">
        <div class="px-4 py-3 bg-[#eef2f7] border-b border-[#dde1e6] uppercase text-[#0f2c59] text-[11px] font-bold tracking-widest">
            Resumen General
        </div>
        <div class="p-6">
            <p class="text-[13px] text-gray-700 mb-6">
                Bienvenido, <asp:Label ID="lblUserName" runat="server" CssClass="font-bold text-black"></asp:Label>. Su sesi&oacute;n ha iniciado con el rol de <strong class="capitalize"><asp:Label ID="lblUserRole" runat="server"></asp:Label></strong>.
                A continuaci&oacute;n se presenta el estado actual del inventario.
            </p>

            <div class="grid grid-cols-2 lg:grid-cols-4 gap-4">
                
                <div class="border border-gray-200 border-l-4 border-l-[#0f4a8a] bg-[#0f4a8a]/5 p-4 flex items-center gap-4 group hover:shadow-md transition-shadow">
                    <svg xmlns="http://www.w3.org/2000/svg" width="32" height="32" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" class="text-[#0f4a8a]/60 group-hover:text-[#0f4a8a] transition-colors"><line x1="16.5" y1="9.4" x2="7.5" y2="4.21"/><path d="M21 16V8a2 2 0 0 0-1-1.73l-7-4a2 2 0 0 0-2 0l-7 4A2 2 0 0 0 3 8v8a2 2 0 0 0 1 1.73l7 4a2 2 0 0 0 2 0l7-4A2 2 0 0 0 21 16z"/><polyline points="3.27 6.96 12 12.01 20.73 6.96"/><line x1="12" y1="22.08" x2="12" y2="12"/></svg>
                    <div>
                        <div class="text-[10px] uppercase text-gray-500 tracking-wider font-semibold mb-1">Productos Registrados</div>
                        <div class="text-2xl font-bold text-gray-800"><asp:Literal ID="litTotalProductos" runat="server">0</asp:Literal></div>
                    </div>
                </div>
                
                <div class="border border-gray-200 border-l-4 border-l-[#eab308] bg-[#eab308]/5 p-4 flex items-center gap-4 group hover:shadow-md transition-shadow">
                    <svg xmlns="http://www.w3.org/2000/svg" width="32" height="32" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" class="text-[#eab308]/60 group-hover:text-[#eab308] transition-colors"><path d="m21.73 18-8-14a2 2 0 0 0-3.48 0l-8 14A2 2 0 0 0 4 21h16a2 2 0 0 0 1.73-3Z"/><line x1="12" y1="9" x2="12" y2="13"/><line x1="12" y1="17" x2="12.01" y2="17"/></svg>
                    <div>
                        <div class="text-[10px] uppercase text-gray-500 tracking-wider font-semibold mb-1">Stock Bajo M&iacute;nimo</div>
                        <div class="text-2xl font-bold text-gray-800"><asp:Literal ID="litStockBajo" runat="server">0</asp:Literal></div>
                    </div>
                </div>
                
                <div class="border border-gray-200 border-l-4 border-l-[#16a34a] bg-[#16a34a]/5 p-4 flex items-center gap-4 group hover:shadow-md transition-shadow">
                    <svg xmlns="http://www.w3.org/2000/svg" width="32" height="32" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" class="text-[#16a34a]/60 group-hover:text-[#16a34a] transition-colors"><path d="M19 17h2c.6 0 1-.4 1-1v-3c0-.9-.7-1.7-1.5-1.9C18.7 10.6 16 10 16 10s-1.3-1.4-2.2-2.3c-.5-.4-1.1-.7-1.8-.7H5c-.6 0-1.1.4-1.4.9l-1.4 2.9A3.7 3.7 0 0 0 2 12v4c0 .6.4 1 1 1h2"/><circle cx="7" cy="17" r="2"/><path d="M9 17h6"/><circle cx="17" cy="17" r="2"/></svg>
                    <div>
                        <div class="text-[10px] uppercase text-gray-500 tracking-wider font-semibold mb-1">Movimientos del Mes</div>
                        <div class="text-2xl font-bold text-gray-800"><asp:Literal ID="litMovimientos" runat="server">0</asp:Literal></div>
                    </div>
                </div>

                <div class="border border-gray-200 border-l-4 border-l-[#e65c00] bg-[#e65c00]/5 p-4 flex items-center gap-4 group hover:shadow-md transition-shadow">
                    <svg xmlns="http://www.w3.org/2000/svg" width="32" height="32" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" class="text-[#e65c00]/60 group-hover:text-[#e65c00] transition-colors"><polyline points="22 7 13.5 15.5 8.5 10.5 2 17"/><polyline points="16 7 22 7 22 13"/></svg>
                    <div>
                        <div class="text-[10px] uppercase text-gray-500 tracking-wider font-semibold mb-1">Valor de Inventario</div>
                        <div class="text-2xl font-bold text-gray-800"><asp:Literal ID="litValorTotal" runat="server">$ 0.00</asp:Literal></div>
                    </div>
                </div>

            </div>
        </div>
    </div>

    <!-- Panel de Últimos Movimientos -->
    <div class="bg-white border border-[#dde1e6] shadow-sm rounded-sm overflow-hidden">
        <div class="px-4 py-3 bg-[#eef2f7] border-b border-[#dde1e6] uppercase text-[#0f2c59] text-[11px] font-bold tracking-widest">
            &Uacute;ltimos Movimientos
        </div>
        <div class="p-0">
            <table class="w-full text-sm text-left">
                <thead class="bg-gray-50/80 border-b border-gray-200 text-[11px] text-gray-500 uppercase">
                    <tr>
                        <th class="px-5 py-3 font-semibold">Folio</th>
                        <th class="px-5 py-3 font-semibold">Fecha</th>
                        <th class="px-5 py-3 font-semibold">Producto</th>
                        <th class="px-5 py-3 font-semibold">Tipo</th>
                        <th class="px-5 py-3 font-semibold text-right">Cantidad</th>
                    </tr>
                </thead>
                <tbody class="divide-y divide-gray-100">
                    <asp:Repeater ID="rptUltimosMovimientos" runat="server">
                        <ItemTemplate>
                            <tr class="hover:bg-blue-50/30 transition-colors">
                                <td class="px-5 py-2.5 font-mono text-[11px] text-gray-600"><%# Eval("Folio") %></td>
                                <td class="px-5 py-2.5 text-gray-600 text-xs"><%# Eval("Fecha") %></td>
                                <td class="px-5 py-2.5 text-gray-800 font-medium text-[13px]"><%# Eval("Producto") %></td>
                                <td class="px-5 py-2.5">
                                    <span class='<%# If(Eval("Tipo").ToString() = "Entrada", "px-2 py-0.5 rounded bg-green-100 text-green-700 text-xs font-semibold", "px-2 py-0.5 rounded bg-red-100 text-red-700 text-xs font-semibold") %>'>
                                        <%# Eval("Tipo") %>
                                    </span>
                                </td>
                                <td class="px-5 py-2.5 text-right font-bold text-gray-700"><%# Eval("Cantidad") %></td>
                            </tr>
                        </ItemTemplate>
                    </asp:Repeater>
                </tbody>
            </table>
        </div>
    </div>
</asp:Content>
