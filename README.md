# S1- Tarea: Implementación de infraestructura reproducible con Bicep — Blob Storage Seguro y Soft Delete

## Descripción de la solución

Se amplió la plantilla modular de Azure Bicep ([main.bicep](main.bicep) y [modules/storage.bicep](modules/storage.bicep)) para reutilizar una única definición de infraestructura en los entornos **DEV** y **TEST** mediante archivos `.bicepparam`:

- **Seguridad preservada en la Storage Account:** `supportsHttpsTrafficOnly: true`, `minimumTlsVersion: 'TLS1_2'` y `allowBlobPublicAccess: false`.
- **Contenedor privado:** recurso `Microsoft.Storage/storageAccounts/blobServices/containers` (`datos-privados` por defecto) configurado con `publicAccess: 'None'`.
- **Blob Soft Delete parametrizado:** recurso `Microsoft.Storage/storageAccounts/blobServices` (`default`) con `deleteRetentionPolicy.enabled: true` y retención configurable (`blobSoftDeleteDays`, rango `1`–`365` días).

## Configuración inicial y final de los entornos

| Entorno | Archivo de parámetros | Retención inicial | Retención final | Contenedor privado |
| :--- | :--- | :---: | :---: | :--- |
| **DEV** | `params/dev.bicepparam` | 7 días | **7 días** | `datos-privados` (`publicAccess: 'None'`) |
| **TEST** | `params/test.bicepparam` | 14 días | **30 días** | `datos-privados` (`publicAccess: 'None'`) |

## Resultados obtenidos

- **Reutilización de plantilla:** una única plantilla y módulo parametrizado gestionan ambos entornos sin duplicación de código.
- **Validación local:** `bicep build`, `bicep build-params` y `bicep lint` ejecutados sin errores ni advertencias sobre `main.bicep`, `params/dev.bicepparam` y `params/test.bicepparam`.
- **Control de cambios con Bicep Snapshot:** mediante los snapshots en `params/dev.snapshot.json` y `params/test.snapshot.json`, se verificó que el cambio de retención de `14` a `30` días afectó únicamente al entorno **TEST**, manteniendo **DEV** sin modificaciones.

## Video de demostración (OneDrive)

- **Enlace al video:** `https://udlaec-my.sharepoint.com/:v:/g/personal/mike_encalada_udla_edu_ec/IQAnvbifAOifQJ_oHMAqY1lbAQ3HAA92zzHP8WGsRMf_GL0?nav=eyJyZWZlcnJhbEluZm8iOnsicmVmZXJyYWxBcHAiOiJPbmVEcml2ZUZvckJ1c2luZXNzIiwicmVmZXJyYWxBcHBQbGF0Zm9ybSI6IldlYiIsInJlZmVycmFsTW9kZSI6InZpZXciLCJyZWZlcnJhbFZpZXciOiJNeUZpbGVzTGlua0NvcHkifX0&e=jCC1sb`
