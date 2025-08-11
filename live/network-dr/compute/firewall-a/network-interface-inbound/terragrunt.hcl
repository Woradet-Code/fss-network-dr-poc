locals {
  common_vars  = read_terragrunt_config(find_in_parent_folders("live/common_vars.hcl"))
}

include "root" {
  path = find_in_parent_folders()
}

terraform {
    source = "../../../../../modules/network-interface"
 
}

dependency "vpc" {
  config_path = "../../../vpc"
  mock_outputs = {
    vpc_id = "vpc_id" 
    private_subnet_id = ["a","b"]
  }
}

dependency "security_group" {
  config_path = "../security-group-interface-inbound"
  mock_outputs = {
    security_group_id = "security_group_id"
    security_group_name = "security_group_name"
  }
}

inputs = merge(
  local.common_vars.inputs,
  {
  network_interface = {
    name = "network-interface-inbound-firewall-a"  
    description = "interface-inbound-firewall-a"
    subnet_id = dependency.vpc.outputs.private_subnet_id[0]
    private_ips = ["10.120.3.254"]
    security_groups = [dependency.security_group.outputs.security_group_id]
  } 
  }   
)