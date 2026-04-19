Imports Parcial.Controllers

Namespace Views.Auth
    Public Class Login
        Inherits System.Web.UI.Page

        Protected WithEvents pnlError As Global.System.Web.UI.WebControls.Panel
        Protected WithEvents lblError As Global.System.Web.UI.WebControls.Label
        Protected WithEvents txtUsuario As Global.System.Web.UI.WebControls.TextBox
        Protected WithEvents txtPassword As Global.System.Web.UI.WebControls.TextBox
        Protected WithEvents btnLogin As Global.System.Web.UI.WebControls.Button
        Protected WithEvents btnDemo1 As Global.System.Web.UI.WebControls.LinkButton
        Protected WithEvents btnDemo2 As Global.System.Web.UI.WebControls.LinkButton
        Protected WithEvents btnDemo3 As Global.System.Web.UI.WebControls.LinkButton
        Protected WithEvents chkRecordar As Global.System.Web.UI.WebControls.CheckBox

        Private _authController As AuthController

        Protected Sub Page_Init(ByVal sender As Object, ByVal e As EventArgs) Handles Me.Init
            _authController = New AuthController()
        End Sub

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs) Handles Me.Load
            If Not IsPostBack Then
                ' Limpiar sesión al acceder a login
                Session.Clear()
            End If
            pnlError.Visible = False
        End Sub

        Protected Sub btnLogin_Click(sender As Object, e As EventArgs) Handles btnLogin.Click
            If Page.IsValid Then
                Dim usuarioTexto As String = txtUsuario.Text.Trim()
                Dim passwordTexto As String = txtPassword.Text.Trim()
                
                Dim user = _authController.Autenticar(usuarioTexto, passwordTexto)

                If user IsNot Nothing Then
                    ' Login exitoso, guardar en Session y redirigir
                    Session("Username") = user.NombreUsuario
                    Session("UserRole") = user.Role
                    Session("UserFullName") = user.Nombre
                    Response.Redirect("~/Default.aspx")
                    Return
                End If

                ' Login fallido
                pnlError.Visible = True
                lblError.Text = "Usuario o contraseña incorrectos. Verifique sus credenciales."
            End If
        End Sub

        ' Manejo de botones de Demo
        Protected Sub BtnDemo1_Click(sender As Object, e As EventArgs)
            txtUsuario.Text = "cmendez"
            txtPassword.Text = "bodega2026"
            pnlError.Visible = False
        End Sub

        Protected Sub BtnDemo2_Click(sender As Object, e As EventArgs)
            txtUsuario.Text = "atorres"
            txtPassword.Text = "super2026"
            pnlError.Visible = False
        End Sub

        Protected Sub BtnDemo3_Click(sender As Object, e As EventArgs)
            txtUsuario.Text = "rsalinas"
            txtPassword.Text = "admin2026"
            pnlError.Visible = False
        End Sub

    End Class
End Namespace
