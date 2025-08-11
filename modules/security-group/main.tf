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
 
#-----Resource security group-----------#
resource "aws_security_group" "security_group_all" {  
  name = var.security_group_all.name
  description       = var.security_group_all.description
  vpc_id            = var.security_group_all.vpc_id
   tags = merge({
    Name = var.security_group_all.name
  },
  var.tags
  )
}

resource "aws_security_group_rule" "dynamic_rule" {
  count             = length(var.security_group_rules)  # Count is set to the length of the security group rules list
  type              = element(var.security_group_rules, count.index).type
  protocol          = element(var.security_group_rules, count.index).protocol
  from_port         = element(var.security_group_rules, count.index).from_port
  to_port           = element(var.security_group_rules, count.index).to_port
  security_group_id = aws_security_group.security_group_all.id

  cidr_blocks = length(element(var.security_group_rules, count.index).cidr_blocks) > 0 ? element(var.security_group_rules, count.index).cidr_blocks : null
  source_security_group_id = element(var.security_group_rules, count.index).source_security_group_id != "" ? element(var.security_group_rules, count.index).source_security_group_id : null
  prefix_list_ids = length(element(var.security_group_rules, count.index).prefix_list_ids) > 0 ? element(var.security_group_rules, count.index).prefix_list_ids : null
}