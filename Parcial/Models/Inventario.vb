Namespace Models
    Public Class Producto
        Public Property Codigo As String
        Public Property Nombre As String
        Public Property Categoria As String
        Public Property Stock As Integer
        Public Property Minimo As Integer
        Public Property Precio As Decimal
    End Class

    Public Class Movimiento
        Public Property Folio As String
        Public Property Fecha As String
        Public Property CodigoProducto As String
        Public Property Producto As String
        Public Property Tipo As String
        Public Property Cantidad As Integer
        Public Property Referencia As String
        Public Property Usuario As String
    End Class
End Namespace
