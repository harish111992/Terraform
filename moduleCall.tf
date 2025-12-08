# Define the structure for a security rule as an object
variable "security_rules" {
    description = "List of security rules for the NSG"
    type = list(object({
        name                       = string
        priority                   = number
        direction                  = string
        access                     = string
        protocol                   = string
        source_port_range          = string
        destination_port_range     = string
        source_address_prefix      = string
        destination_address_prefix = string
        source_port_ranges         = list(string)
        destination_port_ranges    = list(string)
        source_address_prefixes    = list(string)
        destination_address_prefixes = list(string)
        description                = string
    }))
}

module "var.resource_group_name" {
    source = "../Terraform_modules/NetwrokSecurityGroup"
    resource_group_name = var.resource_group_name
    location            = var.location
    nsg_name            = var.nsg_name
    security_rules = var.security_rules
}