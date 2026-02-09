subscription_id = "your-subscription-id"
location        = "australiaeast"
prefix          = "aifoundry"
kvid            = "/subscriptions/your-sub/resourceGroups/your-rg/providers/Microsoft.KeyVault/vaults/your-kv"

# Feature toggles
fwprovision       = true
vmdeploy          = true
bastionprovision  = false
deploy_monitoring = true

# VNet configuration
vnetconfig = {
  hub_vnet_prefix   = "10.100.0.0/23"
  vm_vnet_prefix    = "10.10.10.0/23"
  aiapp_vnet_prefix = "10.10.20.0/23"
}
