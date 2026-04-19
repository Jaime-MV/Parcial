Imports Parcial.Controllers
Imports Parcial.Models
Imports System.Web
Imports System.Linq
Imports System.Collections.Generic

Public Class _Default
    Inherits Page

    Protected WithEvents lblUserName As Global.System.Web.UI.WebControls.Label
    Protected WithEvents lblUserRole As Global.System.Web.UI.WebControls.Label
    Protected WithEvents litTotalProductos As Global.System.Web.UI.WebControls.Literal
    Protected WithEvents litStockBajo As Global.System.Web.UI.WebControls.Literal
    Protected WithEvents litMovimientos As Global.System.Web.UI.WebControls.Literal
    Protected WithEvents litValorTotal As Global.System.Web.UI.WebControls.Literal
    Protected WithEvents rptUltimosMovimientos As Global.System.Web.UI.WebControls.Repeater

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs) Handles Me.Load
        ' Redireccionar a Login si la sesión no existe (seguridad)
        If Session("Username") Is Nothing Then
            Response.Redirect("~/Views/Auth/Login.aspx")
            Return
        End If

        If Not IsPostBack Then
            lblUserName.Text = Session("UserFullName").ToString()
            lblUserRole.Text = Session("UserRole").ToString()
            CargarDashboard()
        End If
    End Sub

    Private Sub CargarDashboard()
        Dim path As String = Server.MapPath("~/App_Data/inventario.json")
        Dim controlador As New InventarioController(path)

        Dim productos As List(Of Producto) = controlador.ObtenerProductos()
        Dim movimientos As List(Of Movimiento) = controlador.ObtenerMovimientos()

        ' Cálculos
        Dim totalProductos As Integer = productos.Count
        Dim stockBajo As Integer = productos.Where(Function(p) p.Stock < p.Minimo).Count()
        Dim valTotal As Decimal = productos.Sum(Function(p) p.Stock * p.Precio)

        ' Render en etiquetas
        litTotalProductos.Text = totalProductos.ToString()
        litStockBajo.Text = stockBajo.ToString()
        litMovimientos.Text = movimientos.Count.ToString()
        litValorTotal.Text = "$ " & valTotal.ToString("N2")

        ' Tomamos los últimos 5 movimientos para la tabla (asumiendo que están ordenados, o cogemos los últimos del array o simplemente los primeros 5 como en tu código React)
        rptUltimosMovimientos.DataSource = movimientos.Take(5).ToList()
        rptUltimosMovimientos.DataBind()
    End Sub

End Class