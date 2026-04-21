Imports Parcial.Controllers
Imports Parcial.Models

Public Class Reportes
    Inherits Page

    Protected WithEvents btnTabGeneral As Global.System.Web.UI.WebControls.LinkButton
    Protected WithEvents btnTabCategoria As Global.System.Web.UI.WebControls.LinkButton
    Protected WithEvents btnTabValorizado As Global.System.Web.UI.WebControls.LinkButton
    Protected WithEvents ddlCategoriaReporte As Global.System.Web.UI.WebControls.DropDownList
    Protected WithEvents litTotalProductos As Global.System.Web.UI.WebControls.Literal
    Protected WithEvents litValorTotal As Global.System.Web.UI.WebControls.Literal

    Protected WithEvents litTituloPanel As Global.System.Web.UI.WebControls.Literal
    Protected WithEvents litFecha As Global.System.Web.UI.WebControls.Literal
    Protected WithEvents litCatSel As Global.System.Web.UI.WebControls.Literal
    Protected WithEvents litRegs As Global.System.Web.UI.WebControls.Literal
    Protected WithEvents litFootUnits As Global.System.Web.UI.WebControls.Literal
    Protected WithEvents litFootValor As Global.System.Web.UI.WebControls.Literal
    Protected WithEvents litGenBy As Global.System.Web.UI.WebControls.Literal

    Protected WithEvents phColCategoria As Global.System.Web.UI.WebControls.PlaceHolder
    Protected WithEvents phColValor As Global.System.Web.UI.WebControls.PlaceHolder
    Protected WithEvents phFootValor As Global.System.Web.UI.WebControls.PlaceHolder
    Protected WithEvents tdColspan As Global.System.Web.UI.HtmlControls.HtmlTableCell

    Protected WithEvents rptReporte As Global.System.Web.UI.WebControls.Repeater

    Public Property VistaEnum As String
        Get
            If ViewState("VistaEnum") Is Nothing Then
                Return "general"
            End If
            Return ViewState("VistaEnum").ToString()
        End Get
        Set(value As String)
            ViewState("VistaEnum") = value
        End Set
    End Property

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs) Handles Me.Load
        If Session("Username") Is Nothing Then
            Response.Redirect("~/Views/Auth/Login.aspx")
            Return
        End If

        If Not IsPostBack Then
            DirectCast(Master.FindControl("litPageTitle"), Literal).Text = "Reporte de Inventario"
            DirectCast(Master.FindControl("litBreadcrumb"), Literal).Text = "Inicio &gt; Reportes"
            
            VistaEnum = "general"
            CargarCategorias()
            CargarReporte()
        End If
    End Sub

    Private Sub CargarCategorias()
        Dim path As String = Server.MapPath("~/App_Data/inventario.json")
        Dim cont As New InventarioController(path)
        Dim cats = cont.ObtenerProductos().Select(Function(p) p.Categoria).Distinct().OrderBy(Function(c) c)

        ddlCategoriaReporte.Items.Clear()
        ddlCategoriaReporte.Items.Add(New ListItem("Todas", "Todas"))
        For Each c In cats
            ddlCategoriaReporte.Items.Add(New ListItem(c, c))
        Next
    End Sub

    Private Sub ActualizarPestanas()
        Dim dcss = "px-4 py-2 text-xs border-b-2 border-transparent text-gray-500 hover:text-gray-700"
        Dim acss = "px-4 py-2 text-xs border-b-2 font-bold border-[#0f2c59] text-[#0f2c59]"

        btnTabGeneral.CssClass = dcss
        btnTabCategoria.CssClass = dcss
        btnTabValorizado.CssClass = dcss

        If VistaEnum = "general" Then
            btnTabGeneral.CssClass = acss
            litTituloPanel.Text = "Vista General"
            phColCategoria.Visible = False
            phColValor.Visible = False
            phFootValor.Visible = False
            tdColspan.ColSpan = 2
        ElseIf VistaEnum = "categoria" Then
            btnTabCategoria.CssClass = acss
            litTituloPanel.Text = "Por Categor&iacute;a"
            phColCategoria.Visible = True
            phColValor.Visible = False
            phFootValor.Visible = False
            tdColspan.ColSpan = 3
        ElseIf VistaEnum = "valorizado" Then
            btnTabValorizado.CssClass = acss
            litTituloPanel.Text = "Inventario Valorizado"
            phColCategoria.Visible = True
            phColValor.Visible = True
            phFootValor.Visible = True
            tdColspan.ColSpan = 3
        End If
    End Sub

    Private Sub CargarReporte()
        ActualizarPestanas()

        Dim path As String = Server.MapPath("~/App_Data/inventario.json")
        Dim cont As New InventarioController(path)
        Dim pdts = cont.ObtenerProductos()

        If ddlCategoriaReporte.SelectedValue <> "Todas" Then
            pdts = pdts.Where(Function(p) p.Categoria = ddlCategoriaReporte.SelectedValue).ToList()
        End If

        ' Order matters logic
        pdts = pdts.OrderBy(Function(p) p.Categoria).ThenBy(Function(p) p.Codigo).ToList()

        ' Metrics
        Dim qty = pdts.Sum(Function(c) c.Stock)
        Dim val = pdts.Sum(Function(c) c.Stock * c.Precio)

        litTotalProductos.Text = pdts.Count.ToString()
        litValorTotal.Text = val.ToString("N2")

        litFecha.Text = DateTime.Now.ToString("dd/MM/yyyy")
        litCatSel.Text = Server.HtmlEncode(ddlCategoriaReporte.SelectedValue)
        litRegs.Text = pdts.Count.ToString()
        
        litFootUnits.Text = qty.ToString()
        litFootValor.Text = val.ToString("N2")

        Dim role As String = If(Session("UserRole"), "SISTEMA").ToString().ToUpper()
        litGenBy.Text = Server.HtmlEncode(role)

        rptReporte.DataSource = pdts
        rptReporte.DataBind()
    End Sub

    Protected Sub rptReporte_ItemDataBound(sender As Object, e As RepeaterItemEventArgs)
        If e.Item.ItemType = ListItemType.Item OrElse e.Item.ItemType = ListItemType.AlternatingItem Then
            Dim tdCategoria As HtmlTableCell = CType(e.Item.FindControl("tdCategoria"), HtmlTableCell)
            Dim tdPrecio As HtmlTableCell = CType(e.Item.FindControl("tdPrecio"), HtmlTableCell)
            Dim tdTotal As HtmlTableCell = CType(e.Item.FindControl("tdTotal"), HtmlTableCell)

            If tdCategoria IsNot Nothing Then tdCategoria.Visible = (VistaEnum <> "general")
            If tdPrecio IsNot Nothing Then tdPrecio.Visible = (VistaEnum = "valorizado")
            If tdTotal IsNot Nothing Then tdTotal.Visible = (VistaEnum = "valorizado")
        End If
    End Sub

    Protected Sub btnTabGeneral_Click(sender As Object, e As EventArgs)
        VistaEnum = "general"
        CargarReporte()
    End Sub

    Protected Sub btnTabCategoria_Click(sender As Object, e As EventArgs)
        VistaEnum = "categoria"
        CargarReporte()
    End Sub

    Protected Sub btnTabValorizado_Click(sender As Object, e As EventArgs)
        VistaEnum = "valorizado"
        CargarReporte()
    End Sub
    
    Protected Sub ddlCategoriaReporte_SelectedIndexChanged(sender As Object, e As EventArgs) Handles ddlCategoriaReporte.SelectedIndexChanged
        CargarReporte()
    End Sub

End Class
