
terraform {
  backend "azurerm" {
    storage_account_name = "ndspdevops"
    container_name       = "azureterraform-izdl"
    key                  = "terraformstate"
    access_key           = "/RxtRMLdNQWmTE3YNSyzP52u5vF2L6kpajmwtOK5XZKQVp+hVOfKMNPGXW2ctZ+TPtgJYuon9554aQfyerJypA=="
  }
  required_providers {
    azurerm = {
      source = "hashicorp/azurerm"
      version = ">= 2.26"
    }

    databricks = {
      source = "databrickslabs/databricks"
    }
  }
}

provider "azurerm" {
  features {}
  skip_provider_registration = "true"

}

# provider "databricks" {
# host=module.azurerm_databricks_workspace.azurerm_databricks_workspace

# }

