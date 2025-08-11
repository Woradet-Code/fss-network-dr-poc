
provider "aws" {
  profile                = var.aws_configuration.profile
  region                 = var.aws_configuration.region
  skip_region_validation = var.aws_configuration.skip_region_validation

  dynamic "assume_role" {
    for_each = var.assume_role != null ? [var.assume_role] : []
    content {
      role_arn = var.assume_role.role_arn
      session_name = length(trimspace(var.assume_role.session_name)) >= 2 ? assume_role.value.session_name : null
    }
  }
}

data "aws_vpcs" "all-vpc" {}


data "aws_vpc" "vpc" {   
   filter {
    name   = var.vpc_filter_tags.tag_key   
    values = [var.vpc_filter_tags.tag_values]  
  }
}
// Public Subnet
data "aws_subnets" "public_subnet" { 
  for_each = var.public_subnet_filter_tags
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.vpc.id]  
  }
  filter {
    name   = each.value.tag_key
    values = [each.value.tag_values]
  }
}


// Private Subnet
data "aws_subnets" "private_subnet" { 
  for_each = var.subnet_private_filter_tags
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.vpc.id]  
  }
  filter {
    name   = each.value.tag_key
    values = [each.value.tag_values]
  }
}

// Mangement Subnet Of Firewall
data "aws_subnets" "mgnt_subnet" { 
  for_each = var.subnet_mgnt_filter_tags
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.vpc.id]  
  }
  filter {
    name   = each.value.tag_key
    values = [each.value.tag_values]
  }
}
 
// Mangement Subnet Of Firewall
data "aws_subnets" "tgw_subnet" { 
  for_each = var.subnet_tgw_filter_tags
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.vpc.id]  
  }
  filter {
    name   = each.value.tag_key
    values = [each.value.tag_values]
  }
} 

// Mangement Subnet Of Firewall
data "aws_subnets" "heartbeat_subnet" { 
  for_each = var.subnet_heartbeat_filter_tags
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.vpc.id]  
  }
  filter {
    name   = each.value.tag_key
    values = [each.value.tag_values]
  }
} 

// Route Table //

// Public Route
data "aws_route_tables" "route_table_public" {
  vpc_id = data.aws_vpc.vpc.id
  filter {
    name   = var.route_public_filter_tags.tag_key
    values = [var.route_public_filter_tags.tag_values]
  }
}

// Private Route
data "aws_route_tables" "route_table_private" {
  vpc_id = data.aws_vpc.vpc.id
  filter {
    name   = var.route_private_filter_tags.tag_key
    values = [var.route_private_filter_tags.tag_values]
  }
}

// Transit Gateway Route
data "aws_route_tables" "route_table_tgw" {
  vpc_id = data.aws_vpc.vpc.id
  filter {
    name   = var.route_tgw_filter_tags.tag_key
    values = [var.route_tgw_filter_tags.tag_values]
  }
}

// Management Route
data "aws_route_tables" "route_table_mgnt" {
  vpc_id = data.aws_vpc.vpc.id
  filter {
    name   = var.route_mgnt_filter_tags.tag_key
    values = [var.route_mgnt_filter_tags.tag_values]
  }
}

// Heartbeat Route
data "aws_route_tables" "route_table_heartbeat" {
  vpc_id = data.aws_vpc.vpc.id
  filter {
    name   = var.route_heartbeat_filter_tags.tag_key
    values = [var.route_heartbeat_filter_tags.tag_values]
  }
}

