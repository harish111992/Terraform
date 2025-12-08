// Data sources to retrieve existing Resource Group Virtual Network.
data "azurerm_resource_group" "DataVNETRG" {
    name = var.VNETRG
}

// Data sources to retrieve existing Virtual Network.
data "azurerm_virtual_network" "DataVnetName" {
  name                = var.VNETNAME
  resource_group_name = data.azurerm_resource_group.DataVNETRG.name
}

// Data sources to retrieve existing Network Security Group.
data "azurerm_network_security_group" "DataNSG" {
  name                = var.network_security_group_name
  resource_group_name = data.azurerm_resource_group.DataVNETRG.name
}

// Data sources to retrieve existing Route Table.
data "azurerm_route_table" "DataRouteTable" {
  name                = var.route_table_name
  resource_group_name = data.azurerm_resource_group.DataVNETRG.name
}

resource "azurerm_subnet" "SUBNET" {
  name                 = var.subnet_name
  resource_group_name  = data.azurerm_resource_group.DataVNETRG.name
  virtual_network_name = data.azurerm_virtual_network.DataVnetName.name
  address_prefixes     = var.address_prefixes
  service_endpoints    = ["Microsoft.Storage", "Microsoft.Sql"]

}

resource "azurerm_subnet_network_security_group_association" "NSG" {
  subnet_id                 = azurerm_subnet.SUBNET.id
  # Ensure that the network security group is defined in your configuration
  network_security_group_id = data.azurerm_network_security_group.DataNSG.id
  }

##################
resource "azurerm_route_table" "RouteTable" {
  count               = var.route_table_name == "" ? 1 : 0
  name                = var.route_table_name != "" ? var.route_table_name : (var.subnet_name != "" ? "${var.subnet_name}-rt" : "default-rt")
  location            = data.azurerm_resource_group.DataVNETRG.location
  resource_group_name = data.azurerm_resource_group.DataVNETRG.name

  route {
    name                   = "default-route"
    address_prefix         = "0.0.0.0/0"
    next_hop_type          = "Internet"
    # next_hop_in_ip_address = "optional, if needed"
  }
}

resource "azurerm_subnet_route_table_association" "AssociateRouteTableDynamic" {
    count         = var.route_table_name == "" ? 1 : 0
    subnet_id     = azurerm_subnet.SUBNET.id
    route_table_id = azurerm_route_table.RouteTable[0].id
}
resource "azurerm_subnet_route_table_association" "AssocoateRouteTable" {
  count         = var.route_table_name != "" ? 1 : 0
  subnet_id     = azurerm_subnet.SUBNET.id
  route_table_id = data.azurerm_route_table.DataRouteTable.id
}