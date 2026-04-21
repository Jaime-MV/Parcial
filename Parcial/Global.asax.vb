Imports System.Web.Optimization

<Assembly: PreApplicationStartMethod(GetType(Parcial.AppStart), "AppInitialize")>

Namespace Parcial
    Public Class AppStart
        Public Shared Sub AppInitialize()
            ' Fires before the application is started
            RouteConfig.RegisterRoutes(RouteTable.Routes)
            BundleConfig.RegisterBundles(BundleTable.Bundles)
        End Sub
    End Class
End Namespace