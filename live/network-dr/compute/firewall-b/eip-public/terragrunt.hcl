locals {
  common_vars  = read_terragrunt_config(find_in_parent_folders("live/common_vars.hcl"))
}

terraform {
    source = "../../../../../modules/eip"
}

include "root" {
  path = find_in_parent_folders()
}

dependency "vpc" {
  config_path = "../../../vpc"
  mock_outputs = {
    subnet_db_id = ""
  }
}

dependency "network_interface" {
  config_path = "../network-interface-outbound"
  mock_outputs = {
    network_interface_id = ""
    network_interface_private_ip = ""
  }
}


inputs = merge(
  local.common_vars.inputs,
  {
    domain = "vpc"
    eip_name = "fss-eip-public-firewall-b" 
    network_interface = dependency.network_interface.outputs.network_interface_id
    associate_with_private_ip = dependency.network_interface.outputs.network_interface_private_ip
    network_interface_id = dependency.network_interface.outputs.network_interface_id
  }   
)