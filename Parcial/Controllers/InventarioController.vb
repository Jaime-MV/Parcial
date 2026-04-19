Imports System.IO
Imports Newtonsoft.Json
Imports Newtonsoft.Json.Linq
Imports Parcial.Models

Namespace Controllers
    Public Class InventarioController
        Private _filePath As String

        Public Sub New(filePath As String)
            _filePath = filePath
        End Sub

        Public Function ObtenerProductos() As List(Of Producto)
            If Not File.Exists(_filePath) Then Return New List(Of Producto)()
            
            Dim json As String = File.ReadAllText(_filePath)
            Dim data As JObject = JObject.Parse(json)
            Return data("productos").ToObject(Of List(Of Producto))()
        End Function

        Public Function ObtenerMovimientos() As List(Of Movimiento)
            If Not File.Exists(_filePath) Then Return New List(Of Movimiento)()
            
            Dim json As String = File.ReadAllText(_filePath)
            Dim data As JObject = JObject.Parse(json)
            Return data("movimientos").ToObject(Of List(Of Movimiento))()
        End Function
    End Class
End Namespace
