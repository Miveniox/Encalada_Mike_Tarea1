targetScope = 'resourceGroup'

@description('Ambiente lógico del despliegue.')
@allowed(['dev', 'test'])
param environment string

@description('Región para los recursos (predeterminada: región del grupo).')
param location string = resourceGroup().location

@description('Prefijo corto para la cuenta de almacenamiento.')
@minLength(3)
@maxLength(10)
param resourcePrefix string = 'stdevops'

@description('Nivel de redundancia del almacenamiento.')
@allowed(['Standard_LRS', 'Standard_GRS'])
param storageSku string = 'Standard_LRS'

@description('Días de retención para Blob Soft Delete.')
@minValue(1)
@maxValue(365)
param blobSoftDeleteDays int

@description('Nombre del contenedor privado de Blob Storage.')
@minLength(3)
@maxLength(63)
param containerName string = 'datos-privados'

var accountName = '${resourcePrefix}${uniqueString(resourceGroup().id, environment)}'
var labels = {
  proyecto: 'diplomado-devops'
  entorno: environment
  responsable: 'equipo-estudiante'
}

module storage './modules/storage.bicep' = {
  name: 'storage-${environment}'
  params: {
    storageName: accountName
    location: location
    skuName: storageSku
    tags: labels
    blobSoftDeleteDays: blobSoftDeleteDays
    containerName: containerName
  }
}

output storageAccountName string = storage.outputs.storageAccountName
output storageAccountId string = storage.outputs.storageAccountId
output containerName string = storage.outputs.containerName
