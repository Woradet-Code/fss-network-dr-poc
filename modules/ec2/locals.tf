locals {
  // This condition for check device name for ebs block storage
  device = [for device in try(var.instance.ebs_block_device, []) : device
  if try(device.device_name != null && device.device_name != "", false)]

  // This confition for check network interface if don't have value via terragrunt
  // Terraform will use network interface default on EC2
  network_interface = [for eni in try(var.instance.network_interface, []) : eni
    if try(eni.network_interface_id != null && eni.network_interface_id != "" && eni.device_index != null && eni.device_index != "", false)]

  map_device = { for idx, disk in local.device : idx => disk }
}