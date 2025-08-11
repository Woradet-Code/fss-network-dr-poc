locals {
  common_vars  = read_terragrunt_config(find_in_parent_folders("live/common_vars.hcl"))
}

terraform {
    source = "../../../../../modules/iam-role"
}

include "root" {
  path = find_in_parent_folders()
}

inputs = merge(
  local.common_vars.inputs,
  {
    create_instance_profile = true
    create_role = true
    role_requires_mfa = false
    path = "/"
    principals = {
      "Service" = ["ec2.amazonaws.com"]
    }
    role_name = "fss-iam-firewall-b"  
    custom_role_policy_arns = [
      "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
    ]
    trusted_role_actions = ["sts:AssumeRole"]
    trusted_role_services = ["ec2.amazonaws.com"]
     
      
  }
)