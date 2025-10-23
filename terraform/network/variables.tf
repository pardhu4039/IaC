variable "region" {
  description = "The default region for AWS Resources"
  default     = "us-east-1"
  type        = string
}

variable "environment" {
  description = "The environment for the VPC"
  type        = string
  default     = "test"
}

variable "namespace" {
  description = "The namespace for the VPC"
  type        = string
  default     = "iac"
}
variable "cidr_block" {
  description = "The CIDR block for the VPC"
  type        = string
  default     = ""
}

variable "azs" {
  description = "A list of availability zones in the region"
  type        = list(string)
  default     = ["us-east-1a", "us-east-1b", "us-east-1c"]
}

variable "private_subnet_names" {
  description = "Names for the private subnets"
  type        = list(string)
  default     = ["Private Subnet One", "Private Subnet Two"]
}

variable "database_subnet_names" {
  description = "Names for the database subnets"
  type        = list(string)
  default     = ["db subnet one", "db subnet two"]
}

variable "elasticache_subnet_names" {
  description = "Names for the elasticache subnets"
  type        = list(string)
  default     = ["Elasticache Subnet One", "Elasticache Subnet Two"]
}

variable "enable_nat_gateway" {
  description = "Enable NAT Gateway"
  type        = bool
  default     = true
}

variable "single_nat_gateway" {
  description = "Use a single NAT Gateway for all AZs"
  type        = bool
  default     = false
}

variable "one_nat_gateway_per_az" {
  description = "Create one NAT Gateway per Availability Zone"
  type        = bool
  default     = true
}

variable "enable_vpn_gateway" {
  description = "Enable VPN Gateway"
  type        = bool
  default     = true
}
