locals {
  common_vars  = read_terragrunt_config(find_in_parent_folders("live/common_vars.hcl"))
}

terraform {
    source = "../../../modules/s3"
}

include "root" {
  path = find_in_parent_folders()
}
 

 
inputs = merge(
  local.common_vars.inputs,
  {
    s3 = {
      name = "fss-s3-storage-key-pair"   
      force_destroy = true
    } 
  }
)

