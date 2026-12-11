resource "azurerm_public_ip" "pip" {
  for_each            = var.linux_vms
  name                = "${each.key}-pip"
  resource_group_name = var.rg_name
  location            = var.location
  allocation_method   = var.pip_allocation
  sku                 = var.pip_sku
  zones               = [each.value]
  domain_name_label   = "${var.hostname_prefix}${each.key}"
  tags                = var.tags
}

resource "azurerm_network_interface" "nic" {
  for_each            = var.linux_vms
  name                = "${each.key}-nic"
  resource_group_name = var.rg_name
  location            = var.location
  tags                = var.tags

  ip_configuration {
    name                          = "${each.key}-ipconfig"
    subnet_id                     = var.subnet_id
    private_ip_address_allocation = var.private_ip_allocation
    public_ip_address_id          = azurerm_public_ip.pip[each.key].id
  }
}

resource "azurerm_linux_virtual_machine" "vm" {
  for_each              = var.linux_vms
  name                  = each.key
  computer_name         = "${var.hostname_prefix}${each.key}"
  resource_group_name   = var.rg_name
  location              = var.location
  size                  = var.vm_size
  zone                  = each.value
  admin_username        = var.admin_username
  network_interface_ids = [azurerm_network_interface.nic[each.key].id]
  tags                  = var.tags

  admin_ssh_key {
    username   = var.admin_username
    public_key = file(var.public_key_path)
  }

  os_disk {
    name                 = "${each.key}-os-disk"
    caching              = var.os_disk.caching
    storage_account_type = var.os_disk.type
  }

  source_image_reference {
    publisher = var.image.publisher
    offer     = var.image.offer
    sku       = var.image.sku
    version   = var.image.version
  }

  boot_diagnostics {
    storage_account_uri = var.storage_uri
  }
}

resource "azurerm_virtual_machine_extension" "network_watcher" {
  for_each                   = var.linux_vms
  name                       = var.network_watcher.name
  virtual_machine_id         = azurerm_linux_virtual_machine.vm[each.key].id
  publisher                  = var.network_watcher.publisher
  type                       = var.network_watcher.type
  type_handler_version       = var.network_watcher.type_handler_version
  auto_upgrade_minor_version = var.auto_upgrade
  tags                       = var.tags
}

resource "azurerm_virtual_machine_extension" "azure_monitor" {
  for_each                   = var.linux_vms
  name                       = var.azure_monitor.name
  virtual_machine_id         = azurerm_linux_virtual_machine.vm[each.key].id
  publisher                  = var.azure_monitor.publisher
  type                       = var.azure_monitor.type
  type_handler_version       = var.azure_monitor.type_handler_version
  auto_upgrade_minor_version = var.auto_upgrade
  tags                       = var.tags
}
