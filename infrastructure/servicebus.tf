resource "azurerm_servicebus_namespace" "aks-keda-sb-lab" {
  name                = "aks-keda-sb-lab-${random_string.random-string.result}"
  resource_group_name = azurerm_resource_group.rg.name 
  location            = azurerm_resource_group.rg.location
  sku                 = "Standard"
}

resource "azurerm_servicebus_queue" "orders" {
  name         = "orders"
  namespace_id = azurerm_servicebus_namespace.aks-keda-sb-lab.id
}

resource "azurerm_role_assignment" "aks-keda-sb-lab-app" {
  scope                = azurerm_servicebus_queue.orders.id
  role_definition_name = "Azure Service Bus Data Owner"
  principal_id         = azurerm_user_assigned_identity.aks-keda-sb-lab-app-identity.principal_id
}

resource "kubernetes_config_map" "service-bus-config" {
  metadata {
    name      = "service-bus-config"
    namespace = kubernetes_namespace.order.metadata.0.name
  }

  data = {
    QUEUE_NAME     = "orders"
    HOST_NAME      = "${azurerm_servicebus_namespace.aks-keda-sb-lab.name}.servicebus.windows.net"
  }

}