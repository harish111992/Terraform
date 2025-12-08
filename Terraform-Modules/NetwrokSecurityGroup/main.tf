data "azurerm_resource_group" "DataVNETRG" {
    name = var.VNET_RG_NAME
}
/* Example usage in a module call (e.g., in your root module .tf file)
module "nsg" {
    source              = "./Terraform-Modules/NetwrokSecurityGroup"
    nsg_name            = "example-nsg"
    resource_group_name = "example-rg"
    location            = "eastus"
    security_rules = [
        {
            name                       = "AllowSSH"
            priority                   = 100
            direction                  = "Inbound"
            access                     = "Allow"
            protocol                   = "Tcp"
            source_port_range          = "*"
            destination_port_range     = "22"
            source_address_prefix      = "*"
            destination_address_prefix = "*"
        },
        {
            name                       = "DenyAllOutbound"
            priority                   = 200
            direction                  = "Outbound"
            access                     = "Deny"
            protocol                   = "*"
            source_port_range          = "*"
            destination_port_range     = "*"
            source_address_prefix      = "*"
            destination_address_prefix = "*"
        }
    ]
}
*/

resource "azurerm_network_security_group" "this" {
    name                = var.nsg_name
    location            = data.azurerm_resource_group.DataVNETRG.location
    resource_group_name = data.azurerm_resource_group.DataVNETRG.name

    dynamic "security_rule" {
        for_each = var.security_rules
        content {
            name                       = security_rule.value.name
            priority                   = security_rule.value.priority
            direction                  = security_rule.value.direction
            access                     = security_rule.value.access
            protocol                   = security_rule.value.protocol
            source_port_range          = security_rule.value.source_port_range
            destination_port_range     = security_rule.value.destination_port_range
            source_address_prefix      = security_rule.value.source_address_prefix
            destination_address_prefix = security_rule.value.destination_address_prefix
        }
    }
}