Public Class _Default
    Inherits Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs) Handles Me.Load
        ' Redireccionar a Login si la sesión no existe (seguridad)
        If Session("Username") Is Nothing Then
            Response.Redirect("~/Views/Auth/Login.aspx")
        End If
    End Sub

End Class