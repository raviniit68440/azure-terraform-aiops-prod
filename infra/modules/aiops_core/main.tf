resource "azurerm_resource_group" "this" {
  name     = "rg-aiops-${var.environment}"
  location = var.location
  tags     = var.tags
}

resource "azurerm_log_analytics_workspace" "this" {
  name                = "law-aiops-${var.environment}"
  location            = azurerm_resource_group.this.location
  resource_group_name = azurerm_resource_group.this.name
  sku                 = "PerGB2018"
  retention_in_days   = 90
  tags                = var.tags
}

resource "azurerm_cognitive_account" "openai" {
  name                = "aoai-aiops-${var.environment}"
  location            = azurerm_resource_group.this.location
  resource_group_name = azurerm_resource_group.this.name
  kind                = "OpenAI"
  sku_name            = "S0"
  tags                = var.tags
}

resource "azurerm_monitor_action_group" "aiops_triage" {
  name                = "ag-aiops-triage-${var.environment}"
  resource_group_name = azurerm_resource_group.this.name
  short_name          = "aiopstriage"
  tags                = var.tags
}
