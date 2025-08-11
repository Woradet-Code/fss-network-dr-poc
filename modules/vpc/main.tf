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
// VPC 
resource "aws_vpc" "ips_vpc" {
  cidr_block           = var.vpc.cidr_block
  enable_dns_support   = var.vpc.enable_dns_support
  enable_dns_hostnames = var.vpc.enable_dns_hostnames
  tags = merge({
    Name = var.vpc.vpc_name
    },
    var.tags
  )
}

// IGW
resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.ips_vpc.id

  tags = merge({
    Name = var.name_igw
    },
    var.tags
  )
}

// Public subnet
resource "aws_subnet" "public_subnet" {
  count = length(var.public_subnet)

  vpc_id            = aws_vpc.ips_vpc.id
  cidr_block        = var.public_subnet[count.index].cidr_block
  availability_zone = var.public_subnet[count.index].availability_zone
  tags = merge(
    {
      Name = var.public_subnet[count.index].name
    },
    var.tags
  )
}

// Private subnet
resource "aws_subnet" "private_subnet" {
  count = length(var.private_subnet)

  vpc_id            = aws_vpc.ips_vpc.id
  cidr_block        = var.private_subnet[count.index].cidr_block
  availability_zone = var.private_subnet[count.index].availability_zone
  tags = merge(
    {
      Name = var.private_subnet[count.index].name
    },
    var.tags
  )
}

// Interface subnet use for all interface service such as TGW, ALB , NLB
resource "aws_subnet" "interface_subnet" {
  count = length(var.interface_subnet)

  vpc_id            = aws_vpc.ips_vpc.id
  cidr_block        = var.interface_subnet[count.index].cidr_block
  availability_zone = var.interface_subnet[count.index].availability_zone
  tags = merge(
    {
      Name = var.interface_subnet[count.index].name
    },
    var.tags
  )
}

// Gwlbe subnet 
resource "aws_subnet" "heartbeat_subnet" {
  count = length(var.heartbeat_subnet)

  vpc_id            = aws_vpc.ips_vpc.id
  cidr_block        = var.heartbeat_subnet[count.index].cidr_block
  availability_zone = var.heartbeat_subnet[count.index].availability_zone
  tags = merge(
    {
      Name = var.heartbeat_subnet[count.index].name
    },
    var.tags
  )
}

// Firewall management subnet
resource "aws_subnet" "firewall_mgnt_subnet" {
  count = length(var.firewall_mgnt_subnet)

  vpc_id            = aws_vpc.ips_vpc.id
  cidr_block        = var.firewall_mgnt_subnet[count.index].cidr_block
  availability_zone = var.firewall_mgnt_subnet[count.index].availability_zone
  tags = merge(
    {
      Name = var.firewall_mgnt_subnet[count.index].name
    },
    var.tags
  )
}



// Public Route table
resource "aws_route_table" "public_rtb" {
  vpc_id = aws_vpc.ips_vpc.id
  tags = merge({
    Name = var.name_public_rtb
    },
    var.tags
  )
}

resource "aws_route_table_association" "association_public_subnet_a_to_public_rtb" {
  count = length(var.public_subnet)

  subnet_id      = aws_subnet.public_subnet[count.index].id
  route_table_id = aws_route_table.public_rtb.id
}



// Private Route table a
resource "aws_route_table" "private_rtb" {
  vpc_id = aws_vpc.ips_vpc.id
  tags = merge({
    Name = var.name_private_rtb
    },
    var.tags
  )
}

resource "aws_route_table_association" "association_private_subnet_a_to_private_rtb" {
  count = length(var.private_subnet)

  subnet_id      = aws_subnet.private_subnet[count.index].id
  route_table_id = aws_route_table.private_rtb.id
}


//TGW route table a
resource "aws_route_table" "interface_rtb" {
  vpc_id = aws_vpc.ips_vpc.id
  tags = merge({
    Name = var.name_interface_rtb
    },
    var.tags
  )
}

resource "aws_route_table_association" "association_interface_subnet_a_to_interface_rtb" {
  count = length(var.interface_subnet)

  subnet_id      = aws_subnet.interface_subnet[count.index].id
  route_table_id = aws_route_table.interface_rtb.id
}



//Heartbeat route table a
resource "aws_route_table" "heartbeat_rtb" {
  vpc_id = aws_vpc.ips_vpc.id
  tags = merge({
    Name = var.name_heartbeat_rtb
    },
    var.tags
  )
}

resource "aws_route_table_association" "association_heartbeat_subnet_a_to_heartbeat_rtb" {
  count = length(var.heartbeat_subnet)

  subnet_id      = aws_subnet.heartbeat_subnet[count.index].id
  route_table_id = aws_route_table.heartbeat_rtb.id
}


 
// firewall mgnt route table 
resource "aws_route_table" "firewall_mgnt_rtb" {
  vpc_id = aws_vpc.ips_vpc.id
  tags = merge({
    Name = var.name_firewall_mgnt_rtb
    },
    var.tags
  )
}

resource "aws_route_table_association" "association_firewall_mgnt_subnet_a_to_firewall_mgnt_rtb" {
  count = length(var.heartbeat_subnet)

  subnet_id      = aws_subnet.firewall_mgnt_subnet[count.index].id
  route_table_id = aws_route_table.firewall_mgnt_rtb.id
}

