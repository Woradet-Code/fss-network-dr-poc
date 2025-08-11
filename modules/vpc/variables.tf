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
  type    = map(any)
  default = {}
}


variable "vpc" {
  type = object({
    vpc_name             = string
    cidr_block           = string
    enable_dns_support   = bool
    enable_dns_hostnames = bool
  })
  default = {
    vpc_name             = ""
    cidr_block           = ""
    enable_dns_support   = true
    enable_dns_hostnames = true
  }
}

variable "name_igw" {
  type = string
  default = ""
}

variable "public_subnet" {
  description = "Public subnet"
  type = list(object({
    name              = string
    cidr_block        = string
    availability_zone = string
  }))
  default = [{
    name              = ""
    cidr_block        = ""
    availability_zone = ""
  }]
}

variable "private_subnet" {
  description = "Private subnet"
  type = list(object({
    name              = string
    cidr_block        = string
    availability_zone = string
  }))
  default = [{
    name              = ""
    cidr_block        = ""
    availability_zone = ""
  }]
}

variable "interface_subnet" {
  description = "Interface subnet this use for TGW , ALB ,NLB Private only."
  type = list(object({
    name              = string
    cidr_block        = string
    availability_zone = string
  }))
  default = [{
    name              = ""
    cidr_block        = ""
    availability_zone = ""
  }]
}

variable "heartbeat_subnet" {
  description = "Gwlbe subnet use for GWLBe only."
  type = list(object({
    name              = string
    cidr_block        = string
    availability_zone = string
  }))
  default = [{
    name              = ""
    cidr_block        = ""
    availability_zone = ""
  }]
}

variable "firewall_mgnt_subnet" {
  description = "Firewall management subnet use for firewall interface management only."
  type = list(object({
    name              = string
    cidr_block        = string
    availability_zone = string
  }))
  default = [{
    name              = ""
    cidr_block        = ""
    availability_zone = ""
  }]
}

// Route table name start
variable "name_public_rtb" {
  description = "Public route table zone a"
  type        = string
  default     = ""
}

variable "name_public_rtb_b" {
  description = "Public route table zone b"
  type        = string
  default     = ""
}

variable "name_private_rtb" {
  description = "Private route table zone a"
  type        = string
  default     = ""
}

variable "name_private_rtb_b" {
  description = "Private route table zone b"
  type        = string
  default     = ""
}

variable "name_heartbeat_rtb" {
  description = "GWLBe route table zone a"
  type        = string
  default     = ""
}

variable "name_gwlbe_rtb_b" {
  description = "GWLBe route table zone b"
  type        = string
  default     = ""
}

variable "name_interface_rtb" {
  description = "TGW route table zone a"
  type        = string
  default     = ""
}

variable "name_interface_rtb_b" {
  description = "TGW route table zone b"
  type        = string
  default     = ""
}

variable "name_firewall_mgnt_rtb" {
  description = "Firewall mgnt route table zone a"
  type        = string
  default     = ""
}

variable "name_firewall_mgnt_rtb_b" {
  description = "Firewall mgnt route table zone b"
  type        = string
  default     = ""
}
// Route table name end
