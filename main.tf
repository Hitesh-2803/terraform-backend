resource "azurerm_resource_group" "railway" {
  name     = "ticketcounter"
  location = "West Europe"
}
resource "azurerm_storage_account" "ticket" {
  depends_on = [
    azurerm_resource_group.railway
  ]
  name                     = "ticketmanagement"
  resource_group_name      = azurerm_resource_group.railway.name
  account_tier             = "Standard"
  account_replication_type = "LRS"
  location                 = "West Europe"
}
resource "azurerm_storage_container" "ticket1" {
  name                  = "ticketcontainer"
  storage_account_id = azurerm_storage_account.ticket.id
  container_access_type = "private"
}