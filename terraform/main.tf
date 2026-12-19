resource "local_file" "ansible_inventory" {
  filename = "${path.module}/../ansible/inventory.ini"
  content  = <<-EOT
    [${var.env_name}]
    ${var.server_name} ansible_host=${var.server_ip} ansible_user=${var.ssh_user} ansible_connection=local
  EOT
}
