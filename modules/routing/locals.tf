locals { 
  routing = flatten([
    for group, routes in var.route : [
      for idx, route in routes : { 
        key = format("%s-%s-%d", group, route.route_table_id, idx + 1)
        value = {
          route_table_id            = route.route_table_id
          destination_cidr_block    = route.destination_cidr_block
          network_interface_id      = route.network_interface_id
          gateway_id                = route.gateway_id
          transit_gateway_id        = route.transit_gateway_id
          nat_gateway_id            = route.nat_gateway_id
          vpc_endpoint_id           = route.vpc_endpoint_id
          vpc_peering_connection_id = route.vpc_peering_connection_id
          egress_only_gateway_id    = route.egress_only_gateway_id
          carrier_gateway_id        = route.carrier_gateway_id
          core_network_arn          = route.core_network_arn
        }
      }
    ]
  ])

  route_map = {
    for route in local.routing : route.key => route.value
  }
}