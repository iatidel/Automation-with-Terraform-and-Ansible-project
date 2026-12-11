locals {
  humber_id = var.humber_id
  location  = var.location

  common_tags = {
    Project        = "CCGC 5502 Automation Project"
    Name           = "iatidel.akik"
    ExpirationDate = "2028-12-31"
    Environment    = "Lab"
  }
}

module "rgroup" {
  source   = "./modules/rgroup-8365"
  rg_name  = "${local.humber_id}-RG"
  location = local.location
  tags     = local.common_tags
}

module "network" {
  source       = "./modules/network-8365"
  rg_name      = module.rgroup.rg_name
  location     = local.location
  tags         = local.common_tags
  vnet_name    = "${local.humber_id}-VNET"
  vnet_space   = var.vnet_space
  subnet_name  = "${local.humber_id}-SUBNET"
  subnet_space = var.subnet_space
  nsg_name     = "${local.humber_id}-NSG"
  nsg_rules    = var.nsg_rules
}

module "common" {
  source       = "./modules/common-8365"
  rg_name      = module.rgroup.rg_name
  location     = local.location
  tags         = local.common_tags
  law_name     = "${local.humber_id}-law"
  vault_name   = "rsv-${local.humber_id}"
  storage_name = "${local.humber_id}storage"
}

module "vmlinux" {
  source              = "./modules/vmlinux-8365"
  hostname_prefix     = var.hostname_prefix
  os_disk             = var.os_disk
  image               = var.image
  network_watcher     = var.network_watcher
  azure_monitor       = var.azure_monitor
  rg_name             = module.rgroup.rg_name
  location            = local.location
  tags                = local.common_tags
  subnet_id           = module.network.subnet_id
  storage_uri         = module.common.storage_uri
  vm_size             = var.linux_vm_size
  admin_username      = var.admin_username
  public_key_path     = var.public_key_path
  private_key_path    = var.private_key_path
  linux_vms           = var.linux_vms
  disk_attachment_ids = module.datadisk.attachment_ids
}

module "vmwindows" {
  source                 = "./modules/vmwindows-8365"
  windows_admin_user     = var.windows_admin_user
  windows_admin_password = var.windows_admin_password
  hostname_prefix        = var.hostname_prefix
  os_disk                = var.os_disk
  os_disk_size           = var.os_disk_size
  fault_domains          = var.fault_domains
  update_domains         = var.update_domains
  windows_image          = var.windows_image
  antimalware            = var.antimalware
  rg_name                = module.rgroup.rg_name
  location               = local.location
  tags                   = local.common_tags
  subnet_id              = module.network.subnet_id
  storage_uri            = module.common.storage_uri
  vm_size                = var.windows_vm_size
  windows_name           = "${local.humber_id}-w-vm"
  avset_name             = "${local.humber_id}-w-avset"
  nb_count               = var.windows_count
}

module "datadisk" {
  source         = "./modules/datadisk-8365"
  rg_name        = module.rgroup.rg_name
  location       = local.location
  tags           = local.common_tags
  linux_vm_ids   = module.vmlinux.vm_ids
  linux_zones    = module.vmlinux.zones
  windows_vm_ids = module.vmwindows.vm_ids
  windows_names  = module.vmwindows.hostnames
  disk_size      = var.disk_size
}

module "loadbalancer" {
  source   = "./modules/loadbalancer-8365"
  rg_name  = module.rgroup.rg_name
  location = local.location
  tags     = local.common_tags
  lb_name  = "${local.humber_id}-LB"
  lb_sku   = var.lb_sku
  nic_ids  = module.vmlinux.nic_ids

  lb_dns_label      = "n${local.humber_id}-lb"
  allocation_method = var.lb_allocation_method
  frontend_name     = "${local.humber_id}-frontend"
  pool_name         = "${local.humber_id}-backend-pool"
  probe_name        = "${local.humber_id}-http-probe"
  rule_name         = "${local.humber_id}-http-rule"
  protocol          = var.lb_protocol
  web_port          = var.lb_web_port
}

module "database" {
  source            = "./modules/database-8365"
  db_admin_user     = var.db_admin_user
  db_admin_password = var.db_admin_password
  rg_name           = module.rgroup.rg_name
  location          = var.db_location
  tags              = local.common_tags
  db_name           = "${local.humber_id}-psql"
  db_version        = var.db_version
  db_sku            = var.db_sku
  db_storage_mb     = var.db_storage_mb
}
