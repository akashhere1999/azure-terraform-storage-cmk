resource "azurerm_storage_account" "sa" {
  name                            = "stakash${random_id.suffix.hex}"
  resource_group_name             = azurerm_resource_group.rg.name
  location                        = azurerm_resource_group.rg.location
  account_tier                    = "Standard"
  account_replication_type        = "LRS"
  
  # Strict Security Hardening
  public_network_access_enabled   = false
  allow_nested_items_to_be_public = false
  shared_access_key_enabled       = false

  identity {
    type         = "UserAssigned"
    identity_ids = [azurerm_user_assigned_identity.storage_identity.id]
  }
}

# Attaches the Key Vault Key to the Storage Account
resource "azurerm_storage_account_customer_managed_key" "cmk_attachment" {
  storage_account_id        = azurerm_storage_account.sa.id
  key_vault_id              = azurerm_key_vault.kv.id
  key_name                  = azurerm_key_vault_key.cmk.name
  user_assigned_identity_id = azurerm_user_assigned_identity.storage_identity.id

  depends_on = [azurerm_storage_account.sa, azurerm_key_vault_key.cmk]
}