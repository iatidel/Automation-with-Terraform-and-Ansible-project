resource "azurerm_log_analytics_workspace" "law" {
  name                = var.law_name
  resource_group_name = var.rg_name
  location            = var.location
  sku                 = var.law_sku
  retention_in_days   = var.law_retention_days
  tags                = var.tags
}

resource "azurerm_recovery_services_vault" "vault" {
  name                = var.vault_name
  resource_group_name = var.rg_name
  location            = var.location
  sku                 = var.vault_sku
  tags                = var.tags
}

resource "azurerm_storage_account" "sa" {
  name                     = var.storage_name
  resource_group_name      = var.rg_name
  location                 = var.location
  account_tier             = var.storage_tier
  account_replication_type = var.storage_replication
  tags                     = var.tags
}
