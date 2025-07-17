output "acr" {
  value       = azurerm_container_registry.acr.name
  description = "Azure Container Registry Name"
}

output "servicebus_namespace" {
  value       = azurerm_servicebus_namespace.aks-keda-sb-lab.name
  description = "Service Bus Namespace"
}

output "managed_identity_id" {
  value       = azurerm_user_assigned_identity.aks-keda-sb-lab-app-identity.client_id
  description = "Managed Identity Client ID"
}