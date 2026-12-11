resource "terraform_data" "hostnames" {
  for_each = var.linux_vms

  input = var.disk_attachment_ids

  depends_on = [
    azurerm_linux_virtual_machine.vm,
    azurerm_virtual_machine_extension.network_watcher,
    azurerm_virtual_machine_extension.azure_monitor
  ]

  connection {
    type        = "ssh"
    host        = azurerm_public_ip.pip[each.key].ip_address
    user        = var.admin_username
    private_key = file(var.private_key_path)
  }

  provisioner "remote-exec" {
    inline = ["hostname"]
  }

  provisioner "local-exec" {
    working_dir = "${path.root}/${var.ansible_dir}"
    command     = each.key == sort(keys(var.linux_vms))[0] ? "ansible-playbook -i ${var.ansible_inventory} ${var.ansible_playbook}" : "echo Playbook runs once for all VMs"
  }
}
