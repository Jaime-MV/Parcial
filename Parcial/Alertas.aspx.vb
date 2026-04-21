Imports Parcial.Controllers
Imports Parcial.Models

Public Class Alertas
    Inherits Page

    Protected WithEvents rptAlertas As Global.System.Web.UI.WebControls.Repeater
    Protected WithEvents litCritico As Global.System.Web.UI.WebControls.Literal
    Protected WithEvents litBajo As Global.System.Web.UI.WebControls.Literal
    Protected WithEvents litNormal As Global.System.Web.UI.WebControls.Literal
    Protected WithEvents litTituloTabla As Global.System.Web.UI.WebControls.Literal
    Protected WithEvents pnlEmpty As Global.System.Web.UI.WebControls.Panel
    Protected WithEvents chkVerTodos As Global.System.Web.UI.WebControls.CheckBox
    Protected WithEvents lblContador As Global.System.Web.UI.WebControls.Label
    Protected WithEvents ddlCategoria As Global.System.Web.UI.WebControls.DropDownList
    Protected WithEvents ddlSeveridad As Global.System.Web.UI.WebControls.DropDownList

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs) Handles Me.Load
        If Session("Username") Is Nothing Then
            Response.Redirect("~/Views/Auth/Login.aspx")
            Return
        End If

        ' Verificar permiso básico si aplica, aunque en este contexto asumiremos libre para el requerimiento o manejado más arriba

        If Not IsPostBack Then
            DirectCast(Master.FindControl("litPageTitle"), Literal).Text = "Alertas de Stock"
            DirectCast(Master.FindControl("litBreadcrumb"), Literal).Text = "Inicio &gt; Alertas"

            CargarFiltrosBase()
            CargarAlertas()
        End If
    End Sub

    Private Sub CargarFiltrosBase()
        Dim path As String = Server.MapPath("~/App_Data/inventario.json")
        Dim controlador As New InventarioController(path)
        Dim productos As List(Of Producto) = controlador.ObtenerProductos()

        Dim categorias = productos.Select(Function(p) p.Categoria).Distinct().OrderBy(Function(c) c).ToList()
        ddlCategoria.Items.Clear()
        ddlCategoria.Items.Add(New ListItem("Todas las Categorías", "Todas"))
        For Each cat In categorias
            ddlCategoria.Items.Add(New ListItem(cat, cat))
        Next
    End Sub

    Private Sub CargarAlertas()
        Dim path As String = Server.MapPath("~/App_Data/inventario.json")
        Dim controlador As New InventarioController(path)
        Dim productos As List(Of Producto) = controlador.ObtenerProductos()

        Dim lowStock = productos.Where(Function(p) p.Stock < p.Minimo).ToList()
        Dim critical = lowStock.Where(Function(p) p.Stock < (p.Minimo * 0.5)).ToList()

        litCritico.Text = critical.Count.ToString()
        litBajo.Text = (lowStock.Count - critical.Count).ToString()
        litNormal.Text = (productos.Count - lowStock.Count).ToString()

        Dim filterData As List(Of Producto) = productos
        litTituloTabla.Text = "Cat&aacute;logo Completo de Inventario"

        ' 1. Filtro base principal
        If ddlSeveridad.SelectedValue = "Critico" Then
            filterData = filterData.Where(Function(p) p.Stock < (p.Minimo * 0.5)).ToList()
            litTituloTabla.Text = "Productos con Stock Cr&iacute;tico"
        ElseIf ddlSeveridad.SelectedValue = "Bajo" Then
            filterData = filterData.Where(Function(p) p.Stock < p.Minimo AndAlso Not (p.Stock < (p.Minimo * 0.5))).ToList()
            litTituloTabla.Text = "Productos con Stock Bajo"
        ElseIf ddlSeveridad.SelectedValue = "Normal" Then
            filterData = filterData.Where(Function(p) p.Stock >= p.Minimo).ToList()
            litTituloTabla.Text = "Productos con Stock Normal"
        Else
            ' Es "Todas"
            If Not chkVerTodos.Checked Then
                filterData = lowStock
                litTituloTabla.Text = "Productos con Stock Bajo M&iacute;nimo"
            End If
        End If

        ' 2. Aplicar filtro de categoría si está seleccionado
        If ddlCategoria.SelectedValue <> "Todas" Then
            filterData = filterData.Where(Function(p) p.Categoria = ddlCategoria.SelectedValue).ToList()
        End If

        ' 3. Ordenar acorde al tipo de visualización
        If chkVerTodos.Checked AndAlso ddlSeveridad.SelectedValue = "Todas" Then
            filterData = filterData.OrderBy(Function(p) p.Categoria).ThenBy(Function(p) p.Nombre).ToList()
        Else
            filterData = filterData.OrderBy(Function(p) (p.Stock / p.Minimo)).ToList()
        End If

        lblContador.Text = filterData.Count.ToString() & " resultados"

        If filterData.Count > 0 Then
            rptAlertas.DataSource = filterData
            rptAlertas.DataBind()
            pnlEmpty.Visible = False
        Else
            pnlEmpty.Visible = True
        End If
    End Sub

    Protected Sub Filtros_Changed(sender As Object, e As EventArgs) Handles chkVerTodos.CheckedChanged, ddlCategoria.SelectedIndexChanged, ddlSeveridad.SelectedIndexChanged
        CargarAlertas()
    End Sub

    Protected Sub rptAlertas_ItemDataBound(sender As Object, e As RepeaterItemEventArgs) Handles rptAlertas.ItemDataBound
        If e.Item.ItemType = ListItemType.Item OrElse e.Item.ItemType = ListItemType.AlternatingItem Then
            Dim p As Producto = CType(e.Item.DataItem, Producto)
            Dim lblSeveridad As Label = CType(e.Item.FindControl("lblSeveridad"), Label)
            
            Dim isCritical As Boolean = p.Stock < (p.Minimo * 0.5)
            Dim isLow As Boolean = p.Stock < p.Minimo AndAlso Not isCritical
            
            If isCritical Then
                lblSeveridad.Text = "<svg class='inline-block mb-0.5' xmlns='http://www.w3.org/2000/svg' width='12' height='12' viewBox='0 0 24 24' fill='none' stroke='currentColor' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'><path d='m21.73 18-8-14a2 2 0 0 0-3.48 0l-8 14A2 2 0 0 0 4 21h16a2 2 0 0 0 1.73-3Z'/><line x1='12' y1='9' x2='12' y2='13'/><line x1='12' y1='17' x2='12.01' y2='17'/></svg> CRÍTICO"
                lblSeveridad.CssClass &= " bg-red-100 text-red-700 border-red-200"
            ElseIf isLow Then
                lblSeveridad.Text = "<svg class='inline-block mb-0.5' xmlns='http://www.w3.org/2000/svg' width='12' height='12' viewBox='0 0 24 24' fill='none' stroke='currentColor' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'><path d='m21.73 18-8-14a2 2 0 0 0-3.48 0l-8 14A2 2 0 0 0 4 21h16a2 2 0 0 0 1.73-3Z'/><line x1='12' y1='9' x2='12' y2='13'/><line x1='12' y1='17' x2='12.01' y2='17'/></svg> BAJO"
                lblSeveridad.CssClass &= " bg-yellow-100 text-yellow-700 border-yellow-200"
            Else
                lblSeveridad.Text = "<svg class='inline-block mb-0.5' xmlns='http://www.w3.org/2000/svg' width='12' height='12' viewBox='0 0 24 24' fill='none' stroke='currentColor' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'><path d='M22 11.08V12a10 10 0 1 1-5.93-9.14'/><polyline points='22 4 12 14.01 9 11.01'/></svg> NORMAL"
                lblSeveridad.CssClass &= " bg-green-100 text-green-700 border-green-200"
            End If
        End If
    End Sub
End Class
