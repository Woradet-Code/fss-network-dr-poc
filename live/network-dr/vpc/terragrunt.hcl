locals {
  common_vars  = read_terragrunt_config(find_in_parent_folders("live/common_vars.hcl"))
}

terraform {
    source = "../../../modules/vpc-data-source"
}

include "root" {
  path = find_in_parent_folders()
}
 
inputs = merge(
  local.common_vars.inputs,
  {    
  vpc_id = "vpc-0e82715417e9aa318"

  vpc_filter_tags = {
    tag_key = "tag:Name"
    tag_values = "fss-vpc"
  }
  

  public_subnet_filter_tags = {
    public_subnet_a = {
      tag_key = "tag:Name"
      tag_values = "fss-subnet-public-a"
    },
    public_subnet_b = {
      tag_key = "tag:Name"
      tag_values = "fss-subnet-public-b"
    }
  }
  
  subnet_private_filter_tags = {
    private_subnet_a = {
      tag_key = "tag:Name"
      tag_values = "fss-subnet-private-a"
    },
    private_subnet_b = {
      tag_key = "tag:Name"
      tag_values = "fss-subnet-private-b"
    }
  }
  
  subnet_mgnt_filter_tags = {
    mgnt_subnet_a = {
      tag_key = "tag:Name"
      tag_values = "fss-subnet-mgnt-a"
    },
    mgnt_subnet_b = {
      tag_key = "tag:Name"
      tag_values = "fss-subnet-mgnt-b"
    }
  }
  
  subnet_tgw_filter_tags = {
    tgw_subnet_a = {
      tag_key = "tag:Name"
      tag_values = "fss-subnet-tgw-a"
    },
    tgw_subnet_b = {
      tag_key = "tag:Name"
      tag_values = "fss-subnet-tgw-b"
    }
  }

  subnet_heartbeat_filter_tags = {
    heartbeat_subnet_a = {
      tag_key = "tag:Name"
      tag_values = "fss-subnet-heartbeat-a"
    },
    heartbeat_subnet_b = {
      tag_key = "tag:Name"
      tag_values = "fss-subnet-heartbeat-b"
    }
  }

  route_public_filter_tags = {
    tag_key = "tag:Name"
    tag_values = "fss-rtb-public"
  }
  
  route_private_filter_tags = {
    tag_key = "tag:Name"
    tag_values = "fss-rtb-private"
  }

  route_tgw_filter_tags = {
    tag_key = "tag:Name"
    tag_values = "fss-rtb-tgw"
  }
  
  route_mgnt_filter_tags = {
    tag_key = "tag:Name"
    tag_values = "fss-rtb-mgnt"
  }

  route_heartbeat_filter_tags = {
    tag_key = "tag:Name"
    tag_values = "fss-rtb-heartbeat"
  }

  }
)

