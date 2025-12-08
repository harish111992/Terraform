data "azurerm_resource_group" "DataVNETRG" {
    name = var.VNETRG
}

output "id" {
  value = data.azurerm_resource_group.DataVNETRG.id
}

resource "azurerm_virtual_network" "VNET" {
  name                = var.VNETNAME
  location            = data.azurerm_resource_group.DataVNETRG.location
  resource_group_name = data.azurerm_resource_group.DataVNETRG.name
  address_space       = var.address_space
  dns_servers         = var.dns_servers
}