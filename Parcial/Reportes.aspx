<%@ Page Title="Reportes" Language="VB" MasterPageFile="~/Site.Master" AutoEventWireup="false" CodeBehind="Reportes.aspx.vb" Inherits="Parcial.Reportes" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <!-- Estilos para exportar como PDF via dialogo nativo del navegador -->
    <style>
        @media print {
            body * { visibility: hidden !important; }
            #printArea, #printArea * { visibility: visible !important; }
            #printArea {
                position: absolute !important;
                left: 0 !important;
                top: 0 !important;
                width: 100% !important;
                margin: 0 !important;
                padding: 16px !important;
                font-family: Arial, sans-serif;
            }
            .print-hidden, nav, aside, header, #sidebar { display: none !important; }
            @page {
                size: letter portrait;
                margin: 1cm 1.5cm;
            }
            table { border-collapse: collapse; width: 100%; font-size: 11px; }
            th, td { border-bottom: 1px solid #ccc; padding: 4px 6px; }
            th { border-bottom: 2px solid #000; font-weight: bold; }
            tfoot tr td { border-top: 2px solid #000; font-weight: bold; }
        }
    </style>

    <!-- Panel de Parámetros -->
    <div class="bg-white border border-[#dde1e6] shadow-sm rounded-sm mb-6 print-hidden">
        <div class="px-4 py-3 bg-[#eef2f7] border-b border-[#dde1e6] uppercase text-[#0f2c59] text-[11px] font-bold tracking-widest flex justify-between items-center">
            <span>Par&aacute;metros del Reporte</span>
            <div class="flex gap-2">
                <button type="button" class="flex items-center gap-1 text-[11px] bg-white border border-gray-300 px-3 py-1.5 rounded-sm hover:bg-gray-50 transition-colors shadow-sm" onclick="event.preventDefault(); event.stopPropagation(); window.print(); return false;">
                    <svg xmlns="http://www.w3.org/2000/svg" width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><polyline points="6 9 6 2 18 2 18 9"/><path d="M6 18H4a2 2 0 0 1-2-2v-5a2 2 0 0 1 2-2h16a2 2 0 0 1 2 2v5a2 2 0 0 1-2 2h-2"/><rect width="12" height="8" x="6" y="14"/></svg>
                    Imprimir
                </button>
                <button type="button" class="flex items-center gap-1 text-[11px] bg-[#0f2c59] text-white border border-[#0f2c59] px-3 py-1.5 rounded-sm hover:bg-[#1a3d7a] transition-colors shadow-sm" onclick="event.preventDefault(); event.stopPropagation(); exportarPDF(); return false;">
                    <svg xmlns="http://www.w3.org/2000/svg" width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M14.5 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V7.5L14.5 2z"/><polyline points="14 2 14 8 20 8"/><path d="M12 18v-6"/><path d="m9 15 3 3 3-3"/></svg>
                    Exportar PDF
                </button>
            </div>
        </div>
        <div class="p-6">
            <!-- Pestañas (MultiView lógico) -->
            <div class="flex border-b border-gray-200 mb-6 font-medium">
                <asp:LinkButton ID="btnTabGeneral" runat="server" CssClass="px-4 py-2 text-xs border-b-2 border-transparent text-gray-500 hover:text-gray-700" OnClick="btnTabGeneral_Click">Vista General</asp:LinkButton>
                <asp:LinkButton ID="btnTabCategoria" runat="server" CssClass="px-4 py-2 text-xs border-b-2 border-transparent text-gray-500 hover:text-gray-700" OnClick="btnTabCategoria_Click">Por Categor&iacute;a</asp:LinkButton>
                <asp:LinkButton ID="btnTabValorizado" runat="server" CssClass="px-4 py-2 text-xs border-b-2 border-transparent text-gray-500 hover:text-gray-700" OnClick="btnTabValorizado_Click">Valorizado</asp:LinkButton>
            </div>

            <!-- Filtros Totales -->
            <div class="grid grid-cols-1 md:grid-cols-3 gap-6 items-end">
                <div>
                    <label class="text-[11px] font-bold text-gray-600 block mb-1.5">FILTRAR POR CATEGOR&Iacute;A:</label>
                    <asp:DropDownList ID="ddlCategoriaReporte" runat="server" AutoPostBack="True" CssClass="w-full border border-gray-300 px-3 py-2 text-sm rounded-sm bg-white focus:ring-[#0f2c59] focus:border-[#0f2c59]">
                        <asp:ListItem Text="Todas" Value="Todas"></asp:ListItem>
                    </asp:DropDownList>
                </div>
                <div class="text-xs">
                    <div class="text-gray-500 text-[11px] font-bold mb-1">Total de productos:</div>
                    <div class="text-2xl font-bold text-gray-800"><asp:Literal ID="litTotalProductos" runat="server">0</asp:Literal></div>
                </div>
                <div class="text-xs">
                    <div class="text-gray-500 text-[11px] font-bold mb-1">Valor total:</div>
                    <div class="text-2xl font-bold text-[#0f2c59]">$ <asp:Literal ID="litValorTotal" runat="server">0.00</asp:Literal></div>
                </div>
            </div>
        </div>
    </div>

    <!-- Panel Reporte Impreso -->
    <div class="bg-white border border-[#dde1e6] shadow-sm rounded-sm" id="printArea">
        <div class="px-4 py-3 bg-[#eef2f7] border-b border-[#dde1e6] uppercase text-[#0f2c59] text-[11px] font-bold tracking-widest print-hidden">
            Reporte: <asp:Literal ID="litTituloPanel" runat="server">Vista General</asp:Literal>
        </div>
        
        <div class="p-8">
            <!-- Encabezado Físico -->
            <div class="text-center mb-6 pb-4 border-b-2 border-gray-800">
                <div class="text-xs text-gray-500 tracking-widest mb-1">DISTRIBUIDORA SAN MART&Iacute;N S.A.</div>
                <div class="text-lg font-bold tracking-tight text-gray-900 mb-2">REPORTE DE INVENTARIO</div>
                <div class="text-[11px] text-gray-500 uppercase">
                    Generado: <asp:Literal ID="litFecha" runat="server"></asp:Literal> &mdash; 
                    Categor&iacute;a: <asp:Literal ID="litCatSel" runat="server"></asp:Literal> &mdash; 
                    Total registros: <asp:Literal ID="litRegs" runat="server"></asp:Literal>
                </div>
            </div>

            <!-- Tabla de Reportes -->
            <table class="w-full text-sm">
                <thead>
                    <tr class="border-b-2 border-gray-800 text-gray-800">
                        <th class="text-left px-2 py-2 text-xs font-bold leading-none tracking-wide">C&oacute;digo</th>
                        <th class="text-left px-2 py-2 text-xs font-bold leading-none tracking-wide">Descripci&oacute;n</th>
                        <asp:PlaceHolder ID="phColCategoria" runat="server" Visible="false">
                            <th class="text-left px-2 py-2 text-xs font-bold leading-none tracking-wide">Categor&iacute;a</th>
                        </asp:PlaceHolder>
                        <th class="text-right px-2 py-2 text-xs font-bold leading-none tracking-wide">Unidades</th>
                        <asp:PlaceHolder ID="phColValor" runat="server" Visible="false">
                            <th class="text-right px-2 py-2 text-xs font-bold leading-none tracking-wide">P. Unit.</th>
                            <th class="text-right px-2 py-2 text-xs font-bold leading-none tracking-wide">Total</th>
                        </asp:PlaceHolder>
                    </tr>
                </thead>
                <tbody>
                    <asp:Repeater ID="rptReporte" runat="server" OnItemDataBound="rptReporte_ItemDataBound">
                        <ItemTemplate>
                            <tr class="border-b border-gray-200 hover:bg-gray-50 transition-colors">
                                <td class="px-2 py-2.5 text-[11px] font-mono text-gray-700 font-bold"><%# Eval("Codigo") %></td>
                                <td class="px-2 py-2.5 text-[13px] text-gray-900"><%# Eval("Nombre") %></td>
                                
                                <td class="px-2 py-2.5 text-[13px] text-gray-600" id="tdCategoria" runat="server"><%# Eval("Categoria") %></td>
                                
                                <td class="px-2 py-2.5 text-right text-[13px]"><%# Eval("Stock") %></td>
                                
                                <td class="px-2 py-2.5 text-right text-[13px] text-gray-600" id="tdPrecio" runat="server">$ <%# Convert.ToDecimal(Eval("Precio")).ToString("N2") %></td>
                                <td class="px-2 py-2.5 text-right text-[13px] font-medium" id="tdTotal" runat="server">$ <%# (Convert.ToDecimal(Eval("Precio")) * Convert.ToInt32(Eval("Stock"))).ToString("N2") %></td>
                            </tr>
                        </ItemTemplate>
                    </asp:Repeater>
                </tbody>
                <tfoot>
                    <tr class="border-t-2 border-gray-800 font-bold">
                        <td runat="server" id="tdColspan" class="px-2 py-3 text-right text-[11px] tracking-widest text-gray-900">TOTALES:</td>
                        <td class="px-2 py-3 text-right text-[15px] text-gray-900"><asp:Literal ID="litFootUnits" runat="server">0</asp:Literal></td>
                        <asp:PlaceHolder ID="phFootValor" runat="server" Visible="false">
                            <td></td>
                            <td class="px-2 py-3 text-right text-[15px] text-[#0f2c59] font-bold"><asp:Literal ID="litFootValor" runat="server">$ 0.00</asp:Literal></td>
                        </asp:PlaceHolder>
                    </tr>
                </tfoot>
            </table>

            <!-- Footer Físico -->
            <div class="mt-12 pt-4 border-t border-gray-200 text-[10px] text-gray-500 flex justify-between uppercase tracking-widest">
                <span>Reporte generado por: <asp:Literal ID="litGenBy" runat="server"></asp:Literal></span>
                <span>P&aacute;gina 1 de 1</span>
            </div>
        </div>
    </div>

    <!-- Script para Exportar PDF (nativo del navegador, sin librerias externas) -->
    <script>
        function exportarPDF() {
            // Prepara el titulo de la ventana como nombre sugerido del PDF
            var prevTitle = document.title;
            document.title = 'Reporte_Inventario_San_Martin';
            window.print();
            // Restaura el titulo original
            setTimeout(function() { document.title = prevTitle; }, 500);
        }
    </script>
</asp:Content>
