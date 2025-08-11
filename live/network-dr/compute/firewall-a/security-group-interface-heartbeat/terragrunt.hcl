locals {
  common_vars  = read_terragrunt_config(find_in_parent_folders("live/common_vars.hcl"))
}

terraform {
    source = "../../../../../modules/security-group"
 
}

include "root" {
  path = find_in_parent_folders()
}

dependency "vpc" {
  config_path = "../../../vpc"
  mock_outputs = {
    vpc_id = "" 
  }
}

 

inputs = merge(
  local.common_vars.inputs,
  {

  security_group_all = {
    name         = "network-sg-interface-heartbeat-firewall-a"   
    description  = "network-sg-interface-heartbeat-firewall-a"  
    vpc_id       = dependency.vpc.outputs.vpc_id   
  } 
  
security_group_rules = [
      {
        type                    = "ingress"
        protocol                = "-1"
        from_port               = -1
        to_port                 = -1
        cidr_blocks             = ["10.0.0.0/8"] 
        source_security_group_id = ""          
        prefix_list_ids         = []       
      },
      {
        type                    = "egress"
        protocol                = "-1"
        from_port               = -1
        to_port                 = -1
        cidr_blocks             = ["0.0.0.0/0"]  
        source_security_group_id = ""     
        prefix_list_ids         = []                 
      }
    ]

})





  

