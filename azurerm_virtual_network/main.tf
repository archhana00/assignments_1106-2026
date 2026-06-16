resource "azurerm_virtual_network" "archvnets" {

    for_each = var.archvirtualnet
    
 
  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
  address_space       = each.value.address_space
   }