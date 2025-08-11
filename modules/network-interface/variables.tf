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

variable "network_interface" {
  type = object({
    name            = string
    description     = string
    subnet_id       = string
    private_ips     = optional(set(string))
    security_groups = set(string)
  })
  default = {
    name            = ""
    description     = ""
    subnet_id       = ""
    private_ips     = null 
    security_groups = [""]
  }
}

 