terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "5.16.0"
    }
  }
}

provider "azurerm" {
  features {}
  # Configuration options
}

resource "azurerm_resource_group" "rg-demo" {
  name     = "gaurav-rg"
  location = "Central India"
}
output "azurerm_resource_group" {
  value = azurerm_resource_group.rg-demo.name
}