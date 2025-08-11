
output "security_group_id" {
  description = "Output for Security Group ID"
  value       = aws_security_group.security_group_all.id
}

output "security_group_name" {
  description = "Output for Security Group Name"
  value       = aws_security_group.security_group_all.name
}

output "security_group_description" {
  description = "Output security group description"
  value       = aws_security_group.security_group_all.description
}

output "security_group_vpc_id" {
  description = "Output for Security Group VPC ID"
  value       = aws_security_group.security_group_all.vpc_id
}



# Output for Ingress and Egress Rules
output "security_group_rules" {
  description = "The created security group rules"
  value = {
    ingress = [
      for rule in aws_security_group_rule.dynamic_rule :
      {
        type                    = rule.type
        protocol                = rule.protocol
        from_port               = rule.from_port
        to_port                 = rule.to_port
        cidr_blocks             = rule.cidr_blocks
        source_security_group_id = rule.source_security_group_id
      } if rule.type == "ingress"
    ]
    egress = [
      for rule in aws_security_group_rule.dynamic_rule :
      {
        type                    = rule.type
        protocol                = rule.protocol
        from_port               = rule.from_port
        to_port                 = rule.to_port
        cidr_blocks             = rule.cidr_blocks
        source_security_group_id = rule.source_security_group_id
      } if rule.type == "egress"
    ]
  }
}


output "whoami" {
  value = data.aws_caller_identity.current.arn
}