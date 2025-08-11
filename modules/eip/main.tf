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

resource "aws_eip" "eip" {
  count = length(var.network_interface) > 0 && length(var.associate_with_private_ip) > 0 ? 1 : 0
  domain                    = "vpc"
  network_interface         = var.network_interface
  associate_with_private_ip = var.associate_with_private_ip
  tags = merge(var.tags,
  {Name = var.eip_name})
}


resource "aws_eip_association" "eip_assoc" {
  count = length(var.network_interface_id) > 0 && length(aws_eip.eip) > 0 ? 1 : 0
  # instance_id = var.network_interface_id
  network_interface_id    = var.network_interface_id
  allocation_id = aws_eip.eip[count.index].id
}