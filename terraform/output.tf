output "web_app_default_hostname" {
  description = "The default hostname (URL) of the Azure Web App."
  value       = azurerm_linux_web_app.web_app.default_hostname
}

output "web_app_id" {
  description = "The ID of the provisioned Azure Web App."
  value       = azurerm_linux_web_app.web_app.id
}

output "web_app_principal_id" {
  description = "The System Assigned Managed Identity Principal ID for RBAC."
  value       = azurerm_linux_web_app.web_app.identity[0].principal_id
}