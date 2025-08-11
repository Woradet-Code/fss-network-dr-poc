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

variable "tags" {
  type = map(any)
  default = {}
}

variable "instance" {
  type = object({
    instance_name               = string
    ami                         = string
    instance_type               = string
    availability_zone           = string
    key_name                    = string
    profile                     = string
    security_groups             = optional(set(string))
    subnet_id                   = optional(string)
    associate_public_ip_address = optional(bool)
    network_interface = list(object({
      network_interface_id = optional(string)
      device_index         = optional(number)
    }))

    root_block_device = list(object({
      volume_size           = number
      volume_type           = string
      delete_on_termination = bool
      kms_key_id            = optional(string)
      encrypted             = optional(bool)
    }))

    ebs_block_device = optional(list(object({
      device_name           = optional(string)
      volume_size           = optional(number)
      volume_type           = optional(string)
      delete_on_termination = optional(bool)
      kms_key_id            = optional(string)
      encrypted             = optional(bool)
    })))

  })

  default = {
    instance_name               = ""
    ami                         = ""
    instance_type               = ""
    availability_zone           = ""
    key_name                    = ""
    profile                     = ""
    security_groups             = null
    subnet_id                   = null
    associate_public_ip_address = null
    network_interface = [{
      network_interface_id = ""
      device_index         = 0
    }]

    root_block_device = [{
      volume_size           = 60
      volume_type           = ""
      delete_on_termination = true
      kms_key_id            = null
      encrypted             = true
    }]

    ebs_block_device = null

  }
}

