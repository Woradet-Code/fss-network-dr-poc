locals {
  common_vars  = read_terragrunt_config(find_in_parent_folders("live/common_vars.hcl"))
}

terraform {
    source = "../../../modules/vpc"
}

include "root" {
  path = find_in_parent_folders()
}
 
inputs = merge(
  local.common_vars.inputs,
  {    
  vpc = {
    cidr_block = "10.120.0.0/16"
    vpc_name = "fss-vpc" 
    enable_dns_support = true
    enable_dns_hostnames = true
  }
  name_igw = "fss-igw"

  // Route table name
  name_public_rtb         = "fss-rtb-public"
  name_private_rtb        = "fss-rtb-private"
  name_interface_rtb      = "fss-rtb-tgw"
  name_firewall_mgnt_rtb  = "fss-rtb-mgnt"
  name_heartbeat_rtb      = "fss-rtb-heartbeat" 
  
  public_subnet =[
        {
        name = "fss-subnet-public-a"  
        cidr_block = "10.120.1.0/24"
        availability_zone = "ap-southeast-7a"
        }
        ,
        {
        name = "fss-subnet-public-b"  
        cidr_block = "10.120.2.0/24"
        availability_zone = "ap-southeast-7b"
        }
   ]

  private_subnet = [
        {
        name = "fss-subnet-private-a" 
        cidr_block = "10.120.3.0/24"
        availability_zone = "ap-southeast-7a"
        }
        ,
        {
        name = "fss-subnet-private-b" 
        cidr_block = "10.120.4.0/24"
        availability_zone = "ap-southeast-7b"
        }
   ]

  interface_subnet = [
        {
        name = "fss-subnet-tgw-a"  
        cidr_block = "10.120.5.0/24"
        availability_zone = "ap-southeast-7a"
        },
        {
        name = "fss-subnet-tgw-b" 
        cidr_block = "10.120.6.0/24"
        availability_zone = "ap-southeast-7b"
        }
  ]
  
  heartbeat_subnet = [
        {
        name = "fss-subnet-heartbeat-a"  
        cidr_block = "10.120.7.0/24"
        availability_zone = "ap-southeast-7a"
        },
        {
        name = "fss-subnet-heartbeat-b" 
        cidr_block = "10.120.8.0/24"
        availability_zone = "ap-southeast-7b"
        }
  ]
  
  firewall_mgnt_subnet = [
        {
        name = "fss-subnet-mgnt-a"  
        cidr_block = "10.120.9.0/24"
        availability_zone = "ap-southeast-7a"
        },
        {
        name = "fss-subnet-mgnt-b" 
        cidr_block = "10.120.10.0/24"
        availability_zone = "ap-southeast-7b"
        }
  ]

  
  }
)

