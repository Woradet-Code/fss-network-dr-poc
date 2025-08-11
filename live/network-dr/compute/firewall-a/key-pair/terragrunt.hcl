locals {
  common_vars  = read_terragrunt_config(find_in_parent_folders("live/common_vars.hcl"))
}

terraform {
    source = "../../../../../modules/key-pair"
}


include "root" {
  path = find_in_parent_folders()
}

dependency "s3" {
  config_path = "../../../s3"
  mock_outputs = {
    s3_id = "s3_id"
    s3_name = "s3_name"
  }
}

inputs = merge(
  local.common_vars.inputs,
  {
    key_name = "fss-key-pair-firewall-a"  
    tls = {
      algorithm = "RSA"
      rsa_bits = 2048
    }
    bucket_name = dependency.s3.outputs.s3_name
  }   
)