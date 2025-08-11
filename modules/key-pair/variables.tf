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

variable "tls" {
  type = map(any)
  default = {
    algorithm = ""
    rsa_bits = 2048
  }
}
variable "key_name" {
  type = string
  default = ""
}

variable "bucket_name" {
  type = string
  default = ""
}

