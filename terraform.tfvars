# Azure Subscription
subscription_id = "b9d87a00-a4d8-47d9-84a2-cfd7a9d745d2"

# Location - Australia East as default
location = "australiaeast"

# Naming prefix
prefix = "aifoundryv4"

# Key Vault for secrets
kvid = "/subscriptions/b9d87a00-a4d8-47d9-84a2-cfd7a9d745d2/resourceGroups/Management/providers/Microsoft.KeyVault/vaults/USAZE-MSFTINT-PRD-KVLT03"

# VNet Configuration - Hub and 2 Spoke VNets
vnetconfig = {
  hub_vnet_prefix   = "10.100.0.0/23"   # Hub VNet with Azure Firewall
  vm_vnet_prefix    = "10.10.10.0/23"   # Spoke 1: VM VNet for jump box
  aiapp_vnet_prefix = "10.10.20.0/23"   # Spoke 2: AI App VNet with PE and Agents subnets
}

# Feature flags
fwprovision      = true
vmdeploy         = true
bastionprovision = false
fwsku            = "Standard"

# Admin credentials
admin_username = "azureadmin"
# Set admin_password via environment variable TF_VAR_admin_password
# or pass -var="admin_password=YourPassword" 
# If not set, will read from Key Vault secret "password"

# Private DNS Zones (defaults will be used if not specified)
# private_dns_zones = [
#   "privatelink.cognitiveservices.azure.com",
#   "privatelink.openai.azure.com",
#   "privatelink.services.ai.azure.com",
#   "privatelink.blob.core.windows.net",
#   "privatelink.search.windows.net",
#   "privatelink.documents.azure.com"
# ]
