<%@ Page Title="Alertas de Stock" Language="VB" MasterPageFile="~/Site.Master" AutoEventWireup="false" CodeBehind="Alertas.aspx.vb" Inherits="Parcial.Alertas" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <!-- Panel Resumen -->
    <div class="bg-white border border-[#dde1e6] shadow-sm rounded-sm mb-6">
        <div class="px-4 py-3 bg-[#eef2f7] border-b border-[#dde1e6] uppercase text-[#0f2c59] text-[11px] font-bold tracking-widest">
            Resumen de Alertas
        </div>
        <div class="p-6">
            <div class="grid grid-cols-1 md:grid-cols-3 gap-4">
                <!-- Crítico -->
                <div class="border border-red-200 border-l-4 border-l-red-500 bg-red-50 p-4 transition-shadow">
                    <div class="text-[10px] uppercase text-gray-500 tracking-wider font-semibold mb-1">Cr&iacute;tico</div>
                    <div class="text-2xl font-bold text-red-600"><asp:Literal ID="litCritico" runat="server">0</asp:Literal></div>
                    <div class="text-[11px] text-gray-500">Stock &lt; 50% del m&iacute;nimo</div>
                </div>
                <!-- Bajo -->
                <div class="border border-yellow-200 border-l-4 border-l-yellow-500 bg-yellow-50 p-4 transition-shadow">
                    <div class="text-[10px] uppercase text-gray-500 tracking-wider font-semibold mb-1">Bajo</div>
                    <div class="text-2xl font-bold text-yellow-600"><asp:Literal ID="litBajo" runat="server">0</asp:Literal></div>
                    <div class="text-[11px] text-gray-500">Stock por debajo del m&iacute;nimo</div>
                </div>
                <!-- Normal -->
                <div class="border border-green-200 border-l-4 border-l-green-500 bg-green-50 p-4 transition-shadow">
                    <div class="text-[10px] uppercase text-gray-500 tracking-wider font-semibold mb-1">Normal</div>
                    <div class="text-2xl font-bold text-green-600"><asp:Literal ID="litNormal" runat="server">0</asp:Literal></div>
                    <div class="text-[11px] text-gray-500">Productos en buen nivel</div>
                </div>
            </div>
        </div>
    </div>

    <!-- Panel de Alertas -->
    <div class="bg-white border border-[#dde1e6] shadow-sm rounded-sm overflow-hidden">
        <div class="px-4 py-2 bg-[#eef2f7] border-b border-[#dde1e6] flex justify-between items-center">
            <span class="uppercase text-[#0f2c59] text-[11px] font-bold tracking-widest flex items-center gap-2">
                <asp:Literal ID="litTituloTabla" runat="server">Productos con Stock Bajo M&iacute;nimo</asp:Literal>
                <asp:Label ID="lblContador" runat="server" CssClass="bg-white border text-gray-500 px-2 py-0.5 rounded-full text-[9px] font-medium lowercase shadow-sm"></asp:Label>
            </span>
            <div class="flex items-center gap-3 text-xs text-gray-700">
                <asp:DropDownList ID="ddlSeveridad" runat="server" AutoPostBack="True" CssClass="text-[11px] border-gray-300 rounded-sm py-1 px-2 text-gray-600 bg-white">
                    <asp:ListItem Text="Todas las Severidades" Value="Todas" />
                    <asp:ListItem Text="Cr&iacute;tico" Value="Critico" />
                    <asp:ListItem Text="Bajo" Value="Bajo" />
                    <asp:ListItem Text="Normal" Value="Normal" />
                </asp:DropDownList>
                <asp:DropDownList ID="ddlCategoria" runat="server" AutoPostBack="True" CssClass="text-[11px] border-gray-300 rounded-sm py-1 px-2 text-gray-600 bg-white">
                    <asp:ListItem Text="Todas las Categorías" Value="Todas" />
                </asp:DropDownList>
                <div class="flex items-center gap-1 border-l pl-3 border-gray-300">
                    <asp:CheckBox ID="chkVerTodos" runat="server" AutoPostBack="True" Text="Ver todo" CssClass="cursor-pointer" />
                </div>
            </div>
        </div>
        <div class="p-0">
            <asp:Repeater ID="rptAlertas" runat="server">
                <HeaderTemplate>
                    <table class="w-full text-sm text-left">
                        <thead class="bg-[#f8f9fa] text-gray-600 text-[11px] border-b border-[#dde1e6] uppercase">
                            <tr>
                                <th class="px-4 py-3 font-semibold text-center w-28">Severidad</th>
                                <th class="px-4 py-3 font-semibold">C&oacute;digo</th>
                                <th class="px-4 py-3 font-semibold">Producto</th>
                                <th class="px-4 py-3 font-semibold text-center">Stock Actual</th>
                                <th class="px-4 py-3 font-semibold text-center">M&iacute;nimo</th>
                                <th class="px-4 py-3 font-semibold text-center">Faltante</th>
                                <th class="px-4 py-3 font-semibold text-center">Acci&oacute;n</th>
                            </tr>
                        </thead>
                        <tbody>
                </HeaderTemplate>
                <ItemTemplate>
                            <tr class="border-b border-gray-100 hover:bg-gray-50 transition-colors">
                                <td class="px-4 py-3 text-center">
                                    <asp:Label ID="lblSeveridad" runat="server" CssClass="text-[10px] px-2 py-0.5 font-bold uppercase rounded-sm border inline-flex gap-1 items-center"></asp:Label>
                                </td>
                                <td class="px-4 py-3 text-gray-500 text-xs font-mono"><%# Eval("Codigo") %></td>
                                <td class="px-4 py-3 font-medium text-gray-800"><%# Eval("Nombre") %></td>
                                <td class="px-4 py-3 text-center font-bold text-red-600"><%# Eval("Stock") %></td>
                                <td class="px-4 py-3 text-center text-gray-600"><%# Eval("Minimo") %></td>
                                <td class="px-4 py-3 text-center font-semibold text-yellow-600"><%# Convert.ToInt32(Eval("Minimo")) - Convert.ToInt32(Eval("Stock")) %></td>
                                <td class="px-4 py-3 text-center">
                                    <button class="text-[11px] font-medium text-[#0f2c59] hover:underline" onclick="return false;">Generar OC</button>
                                </td>
                            </tr>
                </ItemTemplate>
                <FooterTemplate>
                        </tbody>
                    </table>
                </FooterTemplate>
            </asp:Repeater>
            <asp:Panel ID="pnlEmpty" runat="server" Visible="false" CssClass="py-8 text-center text-gray-500 text-sm">
                No hay productos con stock bajo en este momento.
            </asp:Panel>
        </div>
    </div>
</asp:Content>
