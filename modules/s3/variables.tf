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

variable "s3" {
  type = object({
    name = string
    force_destroy = bool
  })
  default = {
    name = ""
    force_destroy = true
  }
}


