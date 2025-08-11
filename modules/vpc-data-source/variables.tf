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

variable "vpc_filter_tags" {
  description = "filtering vpc name"
  type = map(string)
  default = {
    tag_key = ""
    tag_values = ""
  }
}

variable "public_subnet_filter_tags" {
  description = "filtering public subnet"
  type = map(object({
    tag_key = string
    tag_values = string
  }))
  default = {
    subnet = {
      tag_key = ""
      tag_values = ""
    }
  }
}

variable "subnet_private_filter_tags" {
  description = "filtering private subnet"
  type = map(object({
    tag_key = string
    tag_values = string
  }))
  default = {
    subnet = {
      tag_key = ""
      tag_values = ""
    }
  }
}

variable "subnet_mgnt_filter_tags" {
  description = "filtering management subnet"
  type = map(object({
    tag_key = string
    tag_values = string
  }))
  default = {
    subnet = {
      tag_key = ""
      tag_values = ""
    }
  }
}

variable "subnet_heartbeat_filter_tags" {
  description = "filtering heartbeat subnet"
  type = map(object({
    tag_key = string
    tag_values = string
  }))
  default = {
    subnet = {
      tag_key = ""
      tag_values = ""
    }
  }
}

variable "subnet_tgw_filter_tags" {
  description = "filtering tgw subnet"
  type = map(object({
    tag_key = string
    tag_values = string
  }))
  default = {
    subnet = {
      tag_key = ""
      tag_values = ""
    }
  }
}

variable "route_public_filter_tags" {
  description = "filtering public route table"
  type = map(string)
  default = {
    tag_key = ""
    tag_values = ""
  }
}

variable "route_private_filter_tags" {
  description = "filtering private route table"
  type = map(string)
  default = {
    tag_key = ""
    tag_values = ""
  }
}

variable "route_tgw_filter_tags" {
  description = "filtering transit gateway route table"
  type = map(string)
  default = {
    tag_key = ""
    tag_values = ""
  }
}

variable "route_mgnt_filter_tags" {
  description = "filtering management route table"
  type = map(string)
  default = {
    tag_key = ""
    tag_values = ""
  }
}

variable "route_heartbeat_filter_tags" {
  description = "filtering heartbeat route table"
  type = map(string)
  default = {
    tag_key = ""
    tag_values = ""
  }
}
