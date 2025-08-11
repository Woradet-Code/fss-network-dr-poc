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
  default = { 
    "Environment"  = ""
    "Project" = ""
    "Company" = ""
  }
}

variable "eip_name" {
  type = string
  default = ""
}

variable "network_interface" {
  type = string
  default = ""
}

variable "associate_with_private_ip" {
  type = string
  default = ""
}

variable "network_interface_id" {
  type = string
  default = ""
}