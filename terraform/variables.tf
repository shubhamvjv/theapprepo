# Define the expected inputs from the Backstage scaffolder

variable "resource_group_name" {
  description = "The name of the resource group."
  type        = string
}

variable "location" {
  description = "The Azure region to deploy resources."
  type        = string
}

variable "app_service_plan_name" {
  description = "The name for the Azure App Service Plan."
  type        = string
}

variable "app_service_name" {
  description = "The globally unique name for the Azure Web App."
  type        = string
}