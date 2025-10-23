module "terraform-aws-arc-tags" {
  source      = "sourcefuse/arc-tags/aws"
  version     = "1.2.7"
  environment = var.environment
  project     = var.project
  extra_tags = {
    Project     = "IaC"
    Environment = "test"
  }
}


module "bootstrap" {
  source  = "sourcefuse/arc-bootstrap/aws"
  version = "1.1.9"

  bucket_name   = var.bucket_name
  dynamodb_name = var.dynamodb_name

  tags = module.terraform-aws-arc-tags.tags
}