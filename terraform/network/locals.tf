locals {
  name        = "${var.namespace}-vpc"
  region      = var.region
  environment = var.environment
  cidr_block  = var.cidr_block

  azs = slice(data.aws_availability_zones.available.names, 1, 3)

  tags = {
    project_name = local.name
    Environment  = local.environment
  }
}