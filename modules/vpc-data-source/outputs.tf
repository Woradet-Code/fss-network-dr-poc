output "aws_vpcs" {
  description = "all vpc id "
  value = data.aws_vpcs.all-vpc.ids
}

output "vpc_id" {
  description = "vpc id for create resource"
  value       =  data.aws_vpc.vpc.id
}  

output "vpc_cidr" {
  description = "cidr block"
  value       =  data.aws_vpc.vpc.cidr_block
} 

output "vpc_cidr_associations" {
  description = "cidr block associations"
  value       =  data.aws_vpc.vpc.cidr_block_associations
} 

output "vpc_arn" {
  description = "vpc arn"
  value       =  data.aws_vpc.vpc.arn
}  

// Public Subnet
output "public_subnet_id" {
description = "subnets public id output type is list" 
 value =  flatten(values(data.aws_subnets.public_subnet)[*].ids)
}

// Private Subnet
output "private_subnet_id" {
description = "subnets private id output type is list" 
 value =  flatten(values(data.aws_subnets.private_subnet)[*].ids)
}

// Mangement Subnet
output "mgnt_subnet_id" {
description = "subnets management id output type is list"
 value =  flatten(values(data.aws_subnets.mgnt_subnet)[*].ids)
}

// Transit gateway Subnet
output "tgw_subnet_id" {
description = "subnets tgw id output type is list"
 value =  flatten(values(data.aws_subnets.tgw_subnet)[*].ids)
}

// Heartbeat Subnet
output "heartbeat_subnet_id" {
description = "route table heartbeat id output type is list"
 value =  flatten(values(data.aws_subnets.heartbeat_subnet)[*].ids)
}
 
// Public Route
output "public_rtb_id" {
description = "public route table id output type is list" 
  value =  data.aws_route_tables.route_table_public.ids
}

// Private Routes
output "private_rtb_id" {
description = "route table compute id output type is list"
  # value = flatten([data.aws_route_tables.route_table_private.ids])
  value =  data.aws_route_tables.route_table_private.ids
}

// Transit Gateway Route
output "tgw_rtb_id" {
description = "route table tgw id output type is list" 
  value = data.aws_route_tables.route_table_tgw.ids
}

// Management Route
output "mgnt_rtb_id" {
description = "route table mgnt id output type is list" 
  value =  data.aws_route_tables.route_table_mgnt.ids
}


// Heartbeat Subnet
output "heartbeat_rtb_id" {  
description = "route table heartbeat id output type is list" 
  value =   data.aws_route_tables.route_table_heartbeat.ids
}

 

 

 