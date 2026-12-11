resource "azurerm_resource_group" "rg" {
  name     = "azure-aks-project-pds-rg-${terraform.workspace}"
  location = "francecentral"
}

resource "azurerm_container_registry" "acr" {
  name                = "${replace(var.fullname, "-", "")}acr${terraform.workspace}"
  resource_group_name = azurerm_resource_group.rg.name
  location            = var.location
  sku                 = "Standard"
}