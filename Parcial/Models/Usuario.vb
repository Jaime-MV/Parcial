Namespace Models
    Public Class Usuario
        Public Property NombreUsuario As String
        Public Property Password As String
        Public Property Role As String
        Public Property Nombre As String

        Public Sub New(nombreUsuario As String, password As String, role As String, nombre As String)
            Me.NombreUsuario = nombreUsuario
            Me.Password = password
            Me.Role = role
            Me.Nombre = nombre
        End Sub
    End Class
End Namespace
