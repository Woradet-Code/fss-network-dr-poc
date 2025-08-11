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
resource "tls_private_key" "tls_key" {
  algorithm = var.tls.algorithm
  rsa_bits  = var.tls.rsa_bits
}

resource "aws_key_pair" "key_pair" {
  key_name   = var.key_name
  public_key = tls_private_key.tls_key.public_key_openssh
  tags       = var.tags
}

resource "local_file" "private_key_file" {
  filename = "${path.module}/${aws_key_pair.key_pair.key_name}.pem"
  content  = tls_private_key.tls_key.private_key_pem
}

resource "aws_s3_object" "private_key_object" {
  bucket = var.bucket_name
  key    = "${aws_key_pair.key_pair.key_name}.pem"
  source = local_file.private_key_file.filename
  depends_on = [local_file.private_key_file]
} 

 