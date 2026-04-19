Public Class SiteMaster
    Inherits MasterPage

    Protected WithEvents lblUser As Global.System.Web.UI.WebControls.Label
    Protected WithEvents lblRoleSub As Global.System.Web.UI.WebControls.Label
    Protected WithEvents btnLogout As Global.System.Web.UI.WebControls.LinkButton

    Protected WithEvents btnMenuInicio As Global.System.Web.UI.WebControls.LinkButton
    Protected WithEvents btnMenuCatalogo As Global.System.Web.UI.WebControls.LinkButton
    Protected WithEvents btnMenuMovimientos As Global.System.Web.UI.WebControls.LinkButton
    Protected WithEvents btnMenuAlertas As Global.System.Web.UI.WebControls.LinkButton
    Protected WithEvents btnMenuReportes As Global.System.Web.UI.WebControls.LinkButton
    
    Protected WithEvents litBreadcrumb As Global.System.Web.UI.WebControls.Literal
    Protected WithEvents litPageTitle As Global.System.Web.UI.WebControls.Literal

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs) Handles Me.Load
        If Not IsPostBack Then
            If Session("Username") IsNot Nothing Then
                Dim fullName = Session("UserFullName").ToString()
                Dim role = Session("UserRole").ToString()
                lblUser.Text = fullName
                lblRoleSub.Text = role
            End If
        End If
    End Sub

    Protected Sub Navigation_Click(sender As Object, e As EventArgs) Handles btnMenuInicio.Click, btnMenuCatalogo.Click, btnMenuMovimientos.Click, btnMenuAlertas.Click, btnMenuReportes.Click
        Dim btn As Global.System.Web.UI.WebControls.LinkButton = CType(sender, Global.System.Web.UI.WebControls.LinkButton)
        Dim viewTarget As String = btn.CommandArgument.ToString()
        Select Case viewTarget
            Case "Inicio"
                Response.Redirect("~/Default.aspx")
            Case "Catalogo"
                Response.Redirect("~/Catalogo.aspx")
            Case "Movimientos"
                Response.Redirect("~/Movimientos.aspx")
            Case "Alertas"
                Response.Redirect("~/Alertas.aspx")
            Case "Reportes"
                Response.Redirect("~/Reportes.aspx")
        End Select
    End Sub

    Protected Sub btnLogout_Click(sender As Object, e As EventArgs) Handles btnLogout.Click
        Session.Clear()
        Response.Redirect("~/Views/Auth/Login.aspx")
    End Sub
End Class