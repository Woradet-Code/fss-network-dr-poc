output "instance_id" {
  value = aws_instance.ec2_instance.id
  description = "ID of instance."
}

output "instance_arn" {
  value = aws_instance.ec2_instance.arn
  description = "Arn of instance."
}

output "instance_ami" {
  value = aws_instance.ec2_instance.ami
  description = "Ami of instance."
}

output "instance_private_ip" {
  value = aws_instance.ec2_instance.private_ip
  description = "Private ip of instance."
}

output "instance_subnet_id" {
  value = aws_instance.ec2_instance.subnet_id
  description = "Subnet of instance."
}

output "instance_interface_id" {
  value = aws_instance.ec2_instance.primary_network_interface_id
  description = "ID of interface instance."
}

output "whoami" {
  value = data.aws_caller_identity.current.arn
}