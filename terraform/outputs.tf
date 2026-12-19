output "inventory_path" {
  value = local_file.ansible_inventory.filename
}

output "inventory_preview" {
  value = local_file.ansible_inventory.content
}
