output "vpc_id" {
  description = "VPC ID created by the VPC module"
  value       = module.custom_vpc.vpc_id
}
output "vpc_cidr_block" {
  description = "The CIDR block of the VPC created by the VPC module"
  value       = module.custom_vpc.vpc_cidr_block
}
output "private_subnets" {
  value = module.custom_vpc.private_subnets
}
output "private_subnets_cidr_blocks" {
  value       = module.custom_vpc.private_subnets_cidr_blocks
  description = "The CIDR blocks of the private subnets created by the VPC module"
}
output "private_route_table_ids" {
  value       = module.custom_vpc.private_route_table_ids
  description = "The IDs of the private route tables created by the VPC module"
}
output "public_subnets" {
  value       = module.custom_vpc.public_subnets
  description = "The IDs of the public subnets created by the VPC module"
}
output "public_subnets_cidr_blocks" {
  value       = module.custom_vpc.public_subnets_cidr_blocks
  description = "The CIDR blocks of the public subnets created by the VPC module"
}
output "igw_id" {
  value       = module.custom_vpc.igw_id
  description = "The ID of the Internet Gateway created by the VPC module"
}
output "azs" {
  value       = module.custom_vpc.azs
  description = "A list of availability zones specified as argument to this module"
}