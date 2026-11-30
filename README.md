API REST Spring para administración de discografías favoritas de empleados de IPLACEX

## Configuración de MongoDB Atlas

La aplicación obtiene la URI de MongoDB Atlas desde la variable de entorno
`MONGODB_URI`. Debes configurar esta variable con la cadena de conexión de tu
clúster antes de iniciar la aplicación.

Spring Boot no carga automáticamente archivos `.env`.

En PowerShell:

```powershell
$env:MONGODB_URI = "mongodb+srv://<usuario>:<contraseña>@<cluster>.mongodb.net/discografia?retryWrites=true&w=majority"
.\gradlew.bat bootRun
```

Reemplaza los valores de ejemplo con los datos de conexión de Atlas. No
incluyas credenciales reales en el repositorio. Las pruebas automatizadas usan
una URI aislada y no verifican la conexión con Atlas:

```powershell
.\gradlew.bat test
```
