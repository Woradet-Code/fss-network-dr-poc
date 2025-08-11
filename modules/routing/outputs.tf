
output "local_route" {
  value = local.routing
}

output "local_route_map" {
  value = local.route_map
}

output "whoami" {
  value = data.aws_caller_identity.current.arn
}
