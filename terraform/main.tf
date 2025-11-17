# Configure the Azure Provider
terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.0"
    }
  }
}

# Define a resource group (If you want to create a new one)
# NOTE: If your users provide an EXISTING resource group name,
# you would change this to a 'data' block instead of a 'resource' block.
resource "azurerm_resource_group" "rg" {
  name     = var.resource_group_name
  location = var.location
}

# Define the App Service Plan (The hosting environment)
resource "azurerm_service_plan" "app_plan" {
  name                = var.app_service_plan_name
  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
  os_type             = "Linux" # Essential for Node/Next.js deployment
  sku_name            = "B1"    # Basic tier (Smallest for Linux App Service)

  # Consider "S1" for production readiness
}

# Define the Azure Web App (The Next.js application container)
resource "azurerm_linux_web_app" "web_app" {
  name                = var.app_service_name
  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_service_plan.app_plan.location
  service_plan_id     = azurerm_service_plan.app_plan.id

  # Configuration specific to Next.js on Linux
  site_config {
    # Set the Node version to match your GitHub Actions and package.json
    # Azure defaults to the latest, but being explicit is safer.
    application_stack {
      node_version = "20-lts"
    }

    # IMPORTANT: Set the custom startup command here as an environment variable
    # This prevents the need for portal/CLI changes after creation!
    # This matches the final command we debugged: node server.js for standalone output.
    always_on        = true
    startup_command  = "node server.js" 
  }

  # This is the URL to connect to the Web App for deployment (optional but useful)
  identity {
    type = "SystemAssigned"
  }
}