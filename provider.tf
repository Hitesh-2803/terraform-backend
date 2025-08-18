terraform {
  backend "azurerm" {
    resource_group_name   = "ticketcounter"
    storage_account_name  = "ticketmanagement"
    container_name        = "ticketcontainer"
    key                   = "terraform.tfstate"
  }

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.40.0"
    }
  }
}

provider "azurerm" {
  features {}
  subscription_id = "177b7e12-5f03-4f63-bcd1-ed6d1d776bff"
}
