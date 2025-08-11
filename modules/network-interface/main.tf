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

resource "aws_network_interface" "interface" {
  subnet_id       = var.network_interface.subnet_id
  private_ips     = try(var.network_interface.private_ips, null)
  security_groups = var.network_interface.security_groups
  description = var.network_interface.name

  lifecycle {
    ignore_changes = [ 
      private_ips
     ]
  }

  tags = merge({
    Name = var.network_interface.name
  },
    var.tags
  )
}