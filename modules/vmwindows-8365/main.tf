resource "azurerm_availability_set" "avs" {
  name                         = var.avset_name
  resource_group_name          = var.rg_name
  location                     = var.location
  platform_fault_domain_count  = var.fault_domains
  platform_update_domain_count = var.update_domains
  tags                         = var.tags
}

resource "azurerm_public_ip" "pip" {
  count               = var.nb_count
  name                = "${var.windows_name}${count.index + 1}-pip"
  resource_group_name = var.rg_name
  location            = var.location
  allocation_method   = var.pip_allocation
  sku                 = var.pip_sku
  domain_name_label   = "${var.hostname_prefix}${var.windows_name}${count.index + 1}"
  tags                = var.tags
}

resource "azurerm_network_interface" "nic" {
  count               = var.nb_count
  name                = "${var.windows_name}${count.index + 1}-nic"
  resource_group_name = var.rg_name
  location            = var.location
  tags                = var.tags

  ip_configuration {
    name                          = "${var.windows_name}${count.index + 1}-ipconfig"
    subnet_id                     = var.subnet_id
    private_ip_address_allocation = var.private_ip_allocation
    public_ip_address_id          = azurerm_public_ip.pip[count.index].id
  }
}

resource "azurerm_windows_virtual_machine" "vm" {
  count                 = var.nb_count
  name                  = "${var.windows_name}${count.index + 1}"
  computer_name         = "${var.hostname_prefix}${var.windows_name}${count.index + 1}"
  resource_group_name   = var.rg_name
  location              = var.location
  size                  = var.vm_size
  admin_username        = var.windows_admin_user
  admin_password        = var.windows_admin_password
  availability_set_id   = azurerm_availability_set.avs.id
  network_interface_ids = [azurerm_network_interface.nic[count.index].id]
  tags                  = var.tags

  winrm_listener {
    protocol = var.winrm_protocol
  }

  os_disk {
    name                 = "${var.windows_name}${count.index + 1}-os-disk"
    caching              = var.os_disk.caching
    storage_account_type = var.os_disk.type
    disk_size_gb         = var.os_disk_size
  }

  source_image_reference {
    publisher = var.windows_image.publisher
    offer     = var.windows_image.offer
    sku       = var.windows_image.sku
    version   = var.windows_image.version
  }

  boot_diagnostics {
    storage_account_uri = var.storage_uri
  }
}

resource "azurerm_virtual_machine_extension" "antimalware" {
  count                      = var.nb_count
  name                       = var.antimalware.name
  virtual_machine_id         = azurerm_windows_virtual_machine.vm[count.index].id
  publisher                  = var.antimalware.publisher
  type                       = var.antimalware.type
  type_handler_version       = var.antimalware.type_handler_version
  auto_upgrade_minor_version = var.auto_upgrade
  tags                       = var.tags

  depends_on = [azurerm_windows_virtual_machine.vm]
}
