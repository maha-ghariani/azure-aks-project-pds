resource "azurerm_resource_group" "rg" {
  name     = "azure-aks-project-pds-rg-${terraform.workspace}"
  location = "francecentral"
}