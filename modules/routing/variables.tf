
variable "aws_configuration" {
  type        = map(string)
  description = "aws setup config"
  default = {
    region  = ""
    profile = ""
    skip_region_validation = true
  }
}

variable "assume_role" {
  type        = map(any)
  description = "iam role for allow assume"
  default = {
    role_arn     = ""
    session_name = ""
  }
}


variable "route" {
  type = map(list(object({
    route_table_id            = string
    destination_cidr_block    = optional(string)
    network_interface_id      = optional(string)
    gateway_id                = optional(string)
    transit_gateway_id        = optional(string)
    nat_gateway_id            = optional(string)
    vpc_endpoint_id           = optional(string)
    vpc_peering_connection_id = optional(string)
    egress_only_gateway_id    = optional(string)
    carrier_gateway_id        = optional(string)
    core_network_arn          = optional(string)
  })))
  default = {
    "route" = [{
      route_table_id            = ""
      destination_cidr_block    = null
      network_interface_id      = null
      gateway_id                = null
      transit_gateway_id        = null
      nat_gateway_id            = null
      vpc_endpoint_id           = null
      vpc_peering_connection_id = null
      egress_only_gateway_id    = null
      carrier_gateway_id        = null
      core_network_arn          = null
    }]
  }

}

