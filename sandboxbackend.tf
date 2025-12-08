terraform {
  backend "azurerm" {
    resource_group_name   = "BerlinDC-TEST"
    storage_account_name  = "tfbackendstgacc01"
    container_name        = "terraform"
    key                   = "sandbox.tfstate"
    sas_token             = ""
  }
}