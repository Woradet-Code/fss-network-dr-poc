locals {
  common_vars  = read_terragrunt_config(find_in_parent_folders("live/common_vars.hcl"))
}

terraform {
    source = "../../../modules/routing"
}

include "root" {
  path = find_in_parent_folders()
}

dependency "vpc" {
  config_path = "../vpc"
  mock_outputs = {  
    igw_id               = "igw_id"
    public_rtb_id        = "public_rtb_id"
    private_rtb_id       = "private_rtb_id"
    interface_rtb_id     = "interface_rtb_id" // tgw rtb
    heartbeat_rtb_id     = "heartbeat_rtb_id"
    firewall_mgnt_rtb_id = "firewall_mgnt_rtb_id"
  }
}

 
 

// This inputs can use on apply and destroy but you must custome for loop.
//-----------------------------------------------------------------------------------
inputs = merge(
  local.common_vars.inputs,
  {
    route = { 
      // This interface route to tgw.
      # interface_rtb_id = [ 
      # for interface_rtb_id in [{
      #   route_table_id = dependency.vpc.outputs.interface_rtb_id
      #   destination_cidr_block = "0.0.0.0/0"
      #   transit_gateway_id = "tgw-0d15460c5a7656fa0" // will know after we created the tgw
      # }
      # ] : {
      #   route_table_id = interface_rtb_id.route_table_id
      #   destination_cidr_block = interface_rtb_id.destination_cidr_block
      #   transit_gateway_id = interface_rtb_id.transit_gateway_id
      # }]
      
      // This eks route route to tgw.
      public = [ 
      for public_rtb in [{
        route_table_id = dependency.vpc.outputs.public_rtb_id
        destination_cidr_block = "0.0.0.0/8"
        gateway_id = dependency.vpc.outputs.igw_id  
      } 
      ] : {
        route_table_id = public_rtb.route_table_id
        destination_cidr_block = public_rtb.destination_cidr_block
        gateway_id = public_rtb.gateway_id
      }]

      // Wati tgw
      # private = [ 
      # for private_rtb in [{
      #   route_table_id = dependency.vpc.outputs.database_rtb_id
      #   destination_cidr_block = "0.0.0.0/0"
      #   transit_gateway_id = "tgw-0d15460c5a7656fa0" // will know after we created the tgw
      # }
      # ] : {
      #   route_table_id = private_rtb.route_table_id
      #   destination_cidr_block = private_rtb.destination_cidr_block
      #   transit_gateway_id = private_rtb.transit_gateway_id
      # }]

      // This mgnt route to igw.
      mgnt = [ 
      for mgnt_rtb in [{
        route_table_id = dependency.vpc.outputs.firewall_mgnt_rtb_id
        destination_cidr_block = "0.0.0.0/0"
        gateway_id = dependency.vpc.outputs.igw_id  
      } 
      ] : {
        route_table_id = mgnt_rtb.route_table_id
        destination_cidr_block = mgnt_rtb.destination_cidr_block
        gateway_id =  mgnt_rtb.gateway_id
      }]
    }
  }
)


 