terraform {
  backend "azurerm" {
    resource_group_name  = "tfstate8365RG"
    storage_account_name = "tfstate8365sa2"
    container_name       = "tfstatefiles"
    key                  = "automation-8365.tfstate"
  }
}
