#--------------------------------------------------------------
# Azure Portal Dashboard
#--------------------------------------------------------------

resource "azurerm_portal_dashboard" "operations" {
  count               = var.deploy_monitoring ? 1 : 0
  name                = "${var.prefix}-operations-dashboard-${random_string.random.result}"
  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location

  tags = {
    "hidden-title" = "Microsoft Foundry BYOV Operations"
    environment    = "production"
    platform       = "ai-foundry"
  }

  dashboard_properties = templatefile("${path.module}/templates/dashboard.tftpl", {
    resource_group_name = azurerm_resource_group.rg.name
    location            = title(replace(azurerm_resource_group.rg.location, "australia", "Australia "))
    ai_foundry_id       = azapi_resource.ai_foundry.id
    firewall_id         = var.fwprovision ? azurerm_firewall.fw[0].id : ""
    law_id              = azurerm_log_analytics_workspace.law.id
    cosmosdb_id         = azurerm_cosmosdb_account.cosmosdb.id
    ai_search_id        = azapi_resource.ai_search.id
    storage_id          = azurerm_storage_account.storage_account.id
    workbook_id         = var.deploy_monitoring ? azurerm_application_insights_workbook.operations[0].id : ""
  })
}

#--------------------------------------------------------------
# Azure Monitor Workbook
#--------------------------------------------------------------

resource "azurerm_application_insights_workbook" "operations" {
  count               = var.deploy_monitoring ? 1 : 0
  name                = "54072ecc-d778-5349-aef6-5de4c196c2ea" # Static GUID for consistent workbook ID
  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
  display_name        = "Microsoft Foundry BYOV Operations"
  source_id           = lower(azurerm_log_analytics_workspace.law.id)

  tags = {
    environment = "production"
    platform    = "ai-foundry"
  }

  data_json = templatefile("${path.module}/templates/workbook.tftpl", {
    resource_group_name = azurerm_resource_group.rg.name
    location            = title(replace(azurerm_resource_group.rg.location, "australia", "Australia "))
    law_id              = azurerm_log_analytics_workspace.law.id
  })
}

#--------------------------------------------------------------
# Outputs
#--------------------------------------------------------------

output "dashboard_id" {
  description = "The ID of the Azure Portal Dashboard"
  value       = var.deploy_monitoring ? azurerm_portal_dashboard.operations[0].id : null
}

output "workbook_id" {
  description = "The ID of the Azure Monitor Workbook"
  value       = var.deploy_monitoring ? azurerm_application_insights_workbook.operations[0].id : null
}
