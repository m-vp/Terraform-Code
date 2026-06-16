terraform {
  required_providers {
    azurerm = {
        source = "hashicorp/azurerm"
        version = "~> 4.58.0"
    }
    random = {
        source = "hashicorp/random"
        version = "~> 3.6"
    }
  }
}

provider "azurerm" {
  features {
  }
}

resource "azurerm_resource_group" "example" {
  name     = "rg-WestEurope"
  location = "West Europe"
}

