variable "VNETNAME" {
    type = string
}

variable "address_space" {
    type = list(string)
}

variable "dns_servers" {
    type = list(string)
}

variable "VNETRG" {
    type = string
}