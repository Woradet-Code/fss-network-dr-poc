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

data "aws_caller_identity" "current" {}

resource "aws_route" "routing" {
  for_each                  = local.route_map
  route_table_id            = try(each.value.route_table_id, null)
  destination_cidr_block    = try(each.value.destination_cidr_block, null)
  network_interface_id      = try(each.value.network_interface_id, null)
  gateway_id                = try(each.value.gateway_id, null)
  transit_gateway_id        = try(each.value.transit_gateway_id, null)
  nat_gateway_id            = try(each.value.nat_gateway_id, null)
  vpc_endpoint_id           = try(each.value.vpc_endpoint_id, null)
  vpc_peering_connection_id = try(each.value.vpc_peering_connection_id, null)
  egress_only_gateway_id    = try(each.value.egress_only_gateway_id, null)
  carrier_gateway_id        = try(each.value.carrier_gateway_id, null)
  core_network_arn          = try(each.value.core_network_arn, null) 
}

