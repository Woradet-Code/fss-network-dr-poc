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

resource "aws_instance" "ec2_instance" {
  ami                         = var.instance.ami
  instance_type               = var.instance.instance_type
  availability_zone           = var.instance.availability_zone
  key_name                    = var.instance.key_name
  iam_instance_profile        = var.instance.profile
  security_groups             = try(var.instance.security_groups, null)
  subnet_id                   = try(var.instance.subnet_id, null)
  associate_public_ip_address = try(var.instance.associate_public_ip_address, null)

  dynamic "network_interface" {
    for_each = local.network_interface
    content {
      network_interface_id = try(network_interface.value.network_interface_id, null)
      device_index         = try(network_interface.value.device_index, null)
    }
  }

  lifecycle {
    ignore_changes = [ 
      network_interface
     ]
   }
   
  dynamic "root_block_device" {
    for_each = var.instance.root_block_device
    content {
      volume_size           = root_block_device.value.volume_size
      volume_type           = root_block_device.value.volume_type
      delete_on_termination = root_block_device.value.delete_on_termination
      kms_key_id            = try(root_block_device.value.kms_key_id, null)
      encrypted             = try(root_block_device.value.encrypted, null)
    }
  }

  dynamic "ebs_block_device" {
    for_each = local.device
    content {
      device_name           = try(ebs_block_device.value.device_name, null)
      volume_size           = try(ebs_block_device.value.volume_size, null)
      volume_type           = try(ebs_block_device.value.volume_type, null)
      delete_on_termination = try(ebs_block_device.value.delete_on_termination, null)
      kms_key_id            = try(ebs_block_device.value.kms_key_id, null)
      encrypted             = try(ebs_block_device.value.encrypted, null)
    }
  }
  tags = merge(
    {
      Name = var.instance.instance_name
    },
    var.tags
  )
}
