Public Class SiteMaster
    Inherits MasterPage

    Protected WithEvents lblUser As Global.System.Web.UI.WebControls.Label
    Protected WithEvents btnLogout As Global.System.Web.UI.WebControls.LinkButton

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs) Handles Me.Load
        If Not IsPostBack Then
            If Session("Username") IsNot Nothing Then
                lblUser.Text = "Hola, " & Session("UserFullName").ToString() & " (" & Session("UserRole").ToString().ToUpper() & ")"
            End If
        End If
    End Sub

    Protected Sub btnLogout_Click(sender As Object, e As EventArgs) Handles btnLogout.Click
        Session.Clear()
        Response.Redirect("~/Views/Auth/Login.aspx")
    End Sub
End Class