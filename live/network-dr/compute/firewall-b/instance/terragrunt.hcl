locals {
  common_vars  = read_terragrunt_config(find_in_parent_folders("live/common_vars.hcl"))
}

include "root" {
  path = find_in_parent_folders()
}

terraform {
    source = "../../../../../modules/ec2"
 
}

dependency "vpc" {
  config_path = "../../../vpc"
  mock_outputs = {
    vpc_id = "" 
  }
}

dependency "key_pair" {
  config_path = "../key-pair"
  mock_outputs = {
    key_name = "key_name" 
  }
}

dependency "iam_role" {
  config_path = "../iam-role"
  mock_outputs = {
    iam_role_arn = ""
    iam_role_name = ""
    iam_instance_profile_name = ""
  }
}

dependency "network_interface_mgnt" {
  config_path = "../network-interface-mgnt"
  mock_outputs = {
    network_interface_id = ""
    network_interface_private_ip = ""
  }
} 

dependency "network_interface_outbound" {
  config_path = "../network-interface-outbound"
  mock_outputs = {
    network_interface_id = ""
    network_interface_private_ip = ""
  }
}

dependency "network_interface_inbound" {
  config_path = "../network-interface-inbound"
  mock_outputs = {
    network_interface_id = ""
    network_interface_private_ip = ""
  }
}

dependency "network_interface_heartbeat" {
  config_path = "../network-interface-heartbeat"
  mock_outputs = {
    network_interface_id = ""
    network_interface_private_ip = ""
  }
}

inputs = merge(
  local.common_vars.inputs,
  {
  instance = {
    instance_name = "fss-firewall-b"  
    ami = "ami-054e2eb63dc3c2f1b"  #Fortinet FortiGate Next-Generation Firewall
    instance_type = "c7i.xlarge"  #"t3.small" 
    availability_zone = "ap-southeast-7b" 
    key_name = dependency.key_pair.outputs.key_name
    profile = dependency.iam_role.outputs.iam_instance_profile_name 
    network_interface = [
    {
      network_interface_id = dependency.network_interface_outbound.outputs.network_interface_id
      device_index = 0
    },
    {
      network_interface_id = dependency.network_interface_inbound.outputs.network_interface_id
      device_index = 1
    },
    {
      network_interface_id = dependency.network_interface_heartbeat.outputs.network_interface_id
      device_index = 2
    },
    
    {
      network_interface_id = dependency.network_interface_mgnt.outputs.network_interface_id
      device_index = 3
    }]

    root_block_device = [{
      volume_size           = 60
      volume_type           = "gp3"
      delete_on_termination = true
    }]

    ebs_block_device = [{}]
  }
 }
)