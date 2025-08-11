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
  type  = map(any)
  description = "iam role for allow assume"
  default = {
    role_arn = ""
    session_name = ""
  }
}

variable "tags" {
  description = "Common tags to apply to all resources"
  type        = map(string)
  default     = {}
}

#----Object Variable for security group-------#
variable "security_group_all" {
  type = map(any)
  default = {
  name        = null
  description = null
  vpc_id      = null
   }
}

variable "security_group_rules" {
  description = "List of security group rules"
  type = list(object({
    type                     = string
    protocol                 = string
    from_port                = number
    to_port                  = number
    cidr_blocks              = list(string)       
    source_security_group_id = string
    prefix_list_ids          = list(string)                      
  }))
  default = []
}









