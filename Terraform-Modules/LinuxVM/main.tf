// VM RG NAME if Already created
data "azurerm_resource_group" "RG_NAME" {
  name = "var.RG_NAME"
}

output "ResourceGroup_id" {
  value = data.azurerm_resource_group.example.id
}

// Virtual Network 
data "azurerm_virtual_network" "VNET_NAME" {
  name                = var.VNET_NAME
  resource_group_name = var.VNET_RG
}

output "virtual_network_id" {
  value = data.azurerm_virtual_network.example.id
}
// Subnet
data "azurerm_subnet" "SUBNET" {
  name                 = var.SUBNET_NAME
  virtual_network_name = var.VNET_NAME
  resource_group_name  = var.VNET_RG
}

output "subnet_id" {
  value = data.azurerm_subnet.SUBNET.id
}
// NSG
data "azurerm_network_security_group" "NSG" {
  name                = var.NSG_NAME
  resource_group_name = azurerm_resource_group.NSG.name
}

output "location" {
  value = data.azurerm_network_security_group.example.location
}
// Azure Netwrok Interface
resource "azurerm_network_interface" "NIC" {
  name                = "example-nic"
  location            = azurerm_resource_group.example.location
  resource_group_name = azurerm_resource_group.example.name

  ip_configuration {
    name                          = "internal"
    subnet_id                     = azurerm_subnet.example.id
    private_ip_address_allocation = "Dynamic"
  }
}
// Linux VM Creation
resource "azurerm_linux_virtual_machine" "LINUX_VM" {
  name                = var.VM_NAME
  resource_group_name = data.azurerm_resource_group.RG_NAME.name
  location            = data.azurerm_resource_group.RG_NAME.location
  size                = "Standard_F2"
  admin_username      = "adminuser"
  network_interface_ids = [
    azurerm_network_interface.example.id,
  ]

  admin_ssh_key {
    username   = "adminuser"
    public_key = file("~/.ssh/id_rsa.pub")
  }

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts"
    version   = "latest"
  }
}
