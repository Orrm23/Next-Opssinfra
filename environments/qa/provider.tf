terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 5.0"
    }
  }
    backend "azurerm" {
    resource_group_name  = "pipelinerg"
    storage_account_name = "storagepipeline123"
    container_name       = "container123"
    key                  = "key123"
  }
}

provider "azurerm" {
  features {}
}
