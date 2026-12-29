resource "azurerm_resource_group" "rg" {
  name     = "myResourceGroup"
  location = "East US"
}

resource "azurerm_resource_group" "rg2" {
  name     = "myResourceGroup2"
  location = "East US"
}

resource "azurerm_virtual_network" "vnet" {
  name                = "dev-vnet"
  resource_group_name = "myResourceGroup"
  location            = "eastus"
  address_space       = ["10.0.0.0/16"]
}

resource "azurerm_subnet" "subnet" {
  name                 = "dev-subnet"
  resource_group_name  = "myResourceGroup"
  virtual_network_name = "dev-vnet"
  address_prefixes     = ["10.0.1.0/24"]
}