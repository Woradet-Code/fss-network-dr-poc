inputs = {
  aws_configuration = {
    "profile" = "terraform"
    "region" = "ap-southeast-7"   
    "skip_region_validation"  = true
  }
  # // assume role to account network for create services.
  # assume_role = {
  #   "role_arn"     = "arn:aws:iam::649830722467:role/network-terraform-assume-role"
  #   "session_name" = "network-account"
  #   }
  
  s3_bucket_name = "poc-fss" // S3 for keep terraform state.
  dynamodb_table_name = "poc-fss" // Dynamo DB for use lock id.
   
  tags = {
    "environment"    = "Prod"
    "created-by"     = "TrueIDC"
    "created-at"     = formatdate("DD-MMM-YY", timestamp())
    "map-migrated"   = "test"
    "managed-by"     = "terraform"
    "module"         = "infra"
  }

}



