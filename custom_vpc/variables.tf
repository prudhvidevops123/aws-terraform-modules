variable "name" {
  description = "The name of the VPC"
  type        = string
}
variable "cidr" {
  description = "The CIDR block for the VPC"
  type        = string
}
variable "azs" {
  description = "A list of availability zones"
  type        = list(string)
}
variable "private_subnets" {
  description = "A list of private subnet CIDR blocks"
  type        = list(string)
}
variable "public_subnets" {
  description = "A list of public subnet CIDR blocks"
  type        = list(string)
}
variable "enable_nat_gateway" {
  description = "Enable NAT Gateway"
  type        = bool
  default     = false
}
variable "enable_vpn_gateway" {
  description = "Enable VPN Gateway"
  type        = bool
  default     = false
}
variable "tags" {
  description = "A map of tags to assign to the VPC"
  type        = map(string)
}

