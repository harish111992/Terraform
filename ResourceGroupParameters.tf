locals {
  rgnames = ["Test-RG", "Test-RG1"]
}

variable "costCentre" {}
variable "PatchingPolicy" {}
variable "DeploymentDate" {}
variable "DesignReference" {}
variable "RGLocation" {}
 
module "RG" {
    source = "./Terraform-Modules/ResourceGroup"
    count = length(local.rgnames)
    providers = {
      azurerm = azurerm.Sandbox
    }
    RGLocation = var.RGLocation
    ResourceGroup = local.rgnames[count.index]
    Mandatory_TAGS = {
          costCentre = var.costCentre
          PatchingPolicy = var.PatchingPolicy
          DeploymentDate = var.DeploymentDate
          DesignReference = var.DesignReference
    }
}


output "ResourceGroupNames" {
  value = [for i in module.RG : i.name]
}