module "vpc" {
  source = "terraform-aws-modules/vpc/aws"

  name = local.name
  cidr = local.cidr_block

  azs                 = local.azs
  private_subnets     = [for k, v in local.azs : cidrsubnet(local.cidr_block, 8, k)]
  public_subnets      = [for k, v in local.azs : cidrsubnet(local.cidr_block, 8, k + 4)]
  database_subnets    = [for k, v in local.azs : cidrsubnet(local.cidr_block, 8, k + 8)]
  elasticache_subnets = [for k, v in local.azs : cidrsubnet(local.cidr_block, 8, k + 12)]
  intra_subnets       = [for k, v in local.azs : cidrsubnet(local.cidr_block, 8, k + 20)]

  private_subnet_names     = var.private_subnet_names
  database_subnet_names    = var.database_subnet_names
  elasticache_subnet_names = var.elasticache_subnet_names
  intra_subnet_names       = []

  enable_nat_gateway     = var.enable_nat_gateway
  single_nat_gateway     = var.single_nat_gateway
  one_nat_gateway_per_az = var.one_nat_gateway_per_az
  enable_vpn_gateway     = var.enable_vpn_gateway

  tags = {
    project_name = local.name
    Environment  = local.environment
  }
}