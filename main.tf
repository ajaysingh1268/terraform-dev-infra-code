resource "azurerm_resource_group" "rg" {
  name     = "myResourceGroup"
  location = "East US"
}

resource "azurerm_resource_group" "rg2" {
  name     = "myResourceGroup2"
  location = "East US"
}