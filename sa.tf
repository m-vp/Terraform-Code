resource "random_string" "storage_suffix" {
  length  = 16
  upper   = false
  special = false
}

resource "azurerm_storage_account" "scripts" {
  name                     = "scripts${random_string.storage_suffix.result}"
  resource_group_name      = azurerm_resource_group.example.name
  location                 = azurerm_resource_group.example.location
  account_tier             = "Standard"
  account_replication_type = "LRS"

  
  allow_nested_items_to_be_public = true

  tags = {
    environment = "staging"
  }
}

resource "azurerm_storage_container" "scripts" {
  name                  = "data"
  storage_account_id    = azurerm_storage_account.scripts.id
  container_access_type = "container" #other vals : private, blob

  
}

resource "azurerm_storage_blob" "script1" {
  name                   = "blob1"
  storage_account_name   = azurerm_storage_account.scripts.name
  storage_container_name = azurerm_storage_container.scripts.name
  type                   = "Block"
  source                 = "script1.sh"
  
}

resource "azurerm_storage_blob" "script2" {
  name                   = "blob2"
  storage_account_name   = azurerm_storage_account.scripts.name
  storage_container_name = azurerm_storage_container.scripts.name
  type                   = "Block"
  source                 = "script2.sh"
  
}

data "azurerm_storage_account_sas" "scripts_sas" {
  connection_string = azurerm_storage_account.scripts.primary_connection_string
  https_only        = true
  signed_version    = "2022-11-02"

  resource_types {
    service   = false
    container = false
    object    = true
  }

  services {
    blob  = true
    queue = false
    table = false
    file  = false
  }

  start  = timestamp()
expiry = timeadd(timestamp(), "24h")

  permissions {
    read    = true
    write   = true
    delete  = false
    list    = false
    add     = true
    create  = true
    update  = false
    process = false
    tag     = false
    filter  = false
  }
}

output "sas_url_query_string" {
  value     = data.azurerm_storage_account_sas.scripts_sas.sas
  sensitive = true
}

# locals {
#   script_url = "${azurerm_storage_blob.script1.url}${data.azurerm_storage_account_sas.scripts_sas.sas}"
# }



locals {
  frontend_script_url = "${azurerm_storage_blob.script1.url}${data.azurerm_storage_account_sas.scripts_sas.sas}"
  backend_script_url  = "${azurerm_storage_blob.script2.url}${data.azurerm_storage_account_sas.scripts_sas.sas}"
}