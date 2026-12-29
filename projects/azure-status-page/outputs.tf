output "website_url" {
  description = "Public HTTPs URL of the demo status page"
  value       = azurerm_storage_account_static_website.site.id
  depends_on  = [azurerm_storage_blob.site_files]

}

output "resource_group_name" {
  description = "Resource group to verify after deployment and cleanup"
  value       = [azurerm_resource_group.site.name]

}

output "storage_account_name" {
  description = "Globally unique StorageV2 account created by Terraform."
  value       = azurerm_storage_account.site.name
}