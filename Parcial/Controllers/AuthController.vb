Imports Parcial.Models

Namespace Controllers
    Public Class AuthController
        ' Diccionario simulando una base de datos de usuarios
        Private _usuarios As Dictionary(Of String, Usuario)

        Public Sub New()
            _usuarios = New Dictionary(Of String, Usuario)(StringComparer.OrdinalIgnoreCase) From {
                {"cmendez", New Usuario("cmendez", "bodega2026", "bodeguero", "Carlos Méndez")},
                {"atorres", New Usuario("atorres", "super2026", "supervisor", "Ana Torres")},
                {"rsalinas", New Usuario("rsalinas", "admin2026", "gerente", "Roberto Salinas")}
            }
        End Sub

        ''' <summary>
        ''' Valida las credenciales y retorna el Usuario si son correctas, Nothing en caso de error.
        ''' </summary>
        Public Function Autenticar(nombreUsuario As String, password As String) As Usuario
            If _usuarios.ContainsKey(nombreUsuario) Then
                Dim user = _usuarios(nombreUsuario)
                If user.Password = password Then
                    Return user
                End If
            End If
            Return Nothing
        End Function
    End Class
End Namespace
