variable "VNETRG" {
    type = string   
}
variable "VNETNAME" {
    type = string
}
variable "network_security_group_name" {
    type = string
}
variable "route_table_name" {
    type = string
}
variable "subnet_name" {
    type = string
}
variable "address_prefixes" {
    type = list(string)
}
