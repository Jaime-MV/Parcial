# ========== ETAPA 1: Construcción (Build) ==========
# Usamos el SDK completo de .NET Framework para tener MSBuild y el compilador de VB.NET
FROM mcr.microsoft.com/dotnet/framework/sdk:4.8 AS build
WORKDIR /app

# Copiamos la configuración de los paquetes de NuGet primero (por la caché de capas de Docker)
COPY Parcial/packages.config ./Parcial/

# Restauramos los paquetes de Nuget para el proyecto
WORKDIR /app/Parcial
RUN nuget restore packages.config -PackagesDirectory ../packages

# Copiamos todo el resto del código fuente a la imagen
WORKDIR /app
COPY Parcial/. ./Parcial/

# Ejecutamos el motor MSBuild instruyéndole que publique la app web ya compilada en C:\out
WORKDIR /app/Parcial
RUN msbuild Parcial.vbproj /p:Configuration=Release /t:WebPublish /p:WebPublishMethod=FileSystem /p:publishUrl=c:\out

# ========== ETAPA 2: Producción (Runtime via IIS) ==========
# Usamos una imagen que tiene Windows, IIS y ASP.NET 4.8 pre-instalado
FROM mcr.microsoft.com/dotnet/framework/aspnet:4.8-windowsservercore-ltsc2019 AS runtime
WORKDIR /inetpub/wwwroot

# Eliminamos la típica página azul estática de IIS
RUN powershell -NoProfile -Command Remove-Item -Recurse C:\inetpub\wwwroot\*

# Copiamos el proyecto YA COMPILADO desde la Etapa 1 a la carpeta del servidor de producción IIS
COPY --from=build C:\out .

# Le damos permisos totales al usuario de IIS sobre la carpeta App_Data (¡Crucial para leer/escribir nuestro JSON!)
RUN icacls "C:\inetpub\wwwroot\App_Data" /grant "IIS_IUSRS:(OI)(CI)F"

# Exponemos el puerto 80 por el cual atiende IIS
EXPOSE 80
