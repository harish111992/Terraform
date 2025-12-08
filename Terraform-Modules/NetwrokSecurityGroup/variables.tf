variable "nsg_name" {
    description = "Name of the Network Security Group"
    type        = string
}
variable "VNET_RG_NAME" {
    description = "Name of the Resource Group where the NSG will be created"
    type        = string
}
variable "security_rules" {
    description = "List of security rules"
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
    }))
    default = []
}