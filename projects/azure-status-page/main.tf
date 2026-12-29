provider "azurerm" {
  features {}
}

locals {
  common_tags = {
    environment = var.environment
    owner       = var.owner
    project     = "azure-status-page"
    managed_by  = "terraform"
  }

  site_files = {
    "index.html" = "text/html; charset=utf-8"
    "404.html"   = "text/html; charset=utf-8"
  }

}

resource "random_string" "suffix" {
  length  = 6
  lower   = true
  numeric = true
  upper   = false
  special = false
}

resource "azurerm_resource_group" "site" {
  name     = "rg-tf-status-${random_string.suffix.result}"
  location = var.location
  tags     = local.common_tags
}

resource "azurerm_storage_account" "site" {
  name                            = "ststatus${random_string.suffix.result}"
  resource_group_name             = azurerm_resource_group.site.name
  location                        = azurerm_resource_group.site.location
  account_tier                    = "Standard"
  account_replication_type        = "LRS"
  account_kind                    = "StorageV2"
  min_tls_version                 = "TLS1_2"
  https_traffic_only_enabled      = true
  allow_nested_items_to_be_public = false
  tags                            = local.common_tags
}

resource "azurerm_storage_account_static_website" "site" {
  storage_account_id = azurerm_storage_account.site.id
  index_document     = "index.html"
  error_404_document = "404.html"
}

resource "azurerm_storage_blob" "site_files" {
  for_each = local.site_files

  name                 = each.key
  storage_container_id = "${azurerm_storage_account.site.id}/blobServices/default/containers/$web"

  type         = "Block"
  content_type = each.value
  source       = "${path.module}/site/${each.key}"
  content_md5  = filemd5("${path.module}/site/${each.key}")

  depends_on = [azurerm_storage_account_static_website.site]
}

