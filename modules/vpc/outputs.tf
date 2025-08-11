output "vpc_id" {
  value       = aws_vpc.ips_vpc.id
  description = "VPC id of ips-vpc"
}

output "vpc_cidr_block" {
  value       = aws_vpc.ips_vpc.cidr_block
  description = "CIDR block of ips-vpc"
}

output "igw_id" {
  value = aws_internet_gateway.igw.id
  description = "ID of igw"
  
}

// Subnet start
output "public_subnet_id" {
  value       = aws_subnet.public_subnet[*].id
  description = "ID of public subnets"
}

output "public_subnet_cidr" {
  value       = aws_subnet.public_subnet[*].cidr_block
  description = "CIDR of public subnets"
}

output "private_subnet_id" {
  value       = aws_subnet.private_subnet[*].id
  description = "ID of private subnets"
}

output "private_subnet_cidr" {
  value       = aws_subnet.private_subnet[*].cidr_block
  description = "CIDR of private subnets"
}

output "interface_subnet_id" {
  value       = aws_subnet.interface_subnet[*].id
  description = "ID of interface subnets"
}

output "interface_subnet_cidr" {
  value       = aws_subnet.interface_subnet[*].cidr_block
  description = "CIDR of interface subnets"
}

output "heartbeat_subnet_id" {
  value       = aws_subnet.heartbeat_subnet[*].id
  description = "ID of interface subnets"
}

output "heartbeat_subnet_cidr" {
  value       = aws_subnet.heartbeat_subnet[*].cidr_block
  description = "CIDR of interface subnets"
}

output "firewall_mgnt_subnet_id" {
  value       = aws_subnet.firewall_mgnt_subnet[*].id
  description = "ID of firewall-mgnt subnets"
}

output "firewall_mgnt_subnet_cidr" {
  value       = aws_subnet.firewall_mgnt_subnet[*].cidr_block
  description = "CIDR of firewall-mgnt subnets"
}
// Subnet end

// Route table start
output "public_rtb_id" {
  value       = aws_route_table.public_rtb.id
  description = "ID of public route table"
}

output "private_rtb_id" {
  value       = aws_route_table.private_rtb.id
  description = "ID of private route table"
}

output "interface_rtb_id" {
  value       = aws_route_table.interface_rtb.id
  description = "ID of interface route table"
}

output "heartbeat_rtb_id" {
  value       = aws_route_table.heartbeat_rtb.id
  description = "ID of gwlbe route table"
}

output "firewall_mgnt_rtb_id" {
  value       = aws_route_table.firewall_mgnt_rtb.id
  description = "ID of firewall mgnt route table"
}

// Route table end
