variable "vpc_cidr" {
  type        = string
  description = "vpc cidr block"
}
variable "tags" {
  type = map(string)
  default = {
    Environment = "Test"
    Created_by  = "Terraform-AWS"
  }
  description = "Tags to be applied to resources"
}
variable "subnet_tags" {
  type = map(string)
  default = {
    Environment = "Test"
    Created_by  = "Terraform-AWS"
  }
  description = "Tags to be applied to resources"
}
variable "subnets" {
  description = "Map of subnets to create"
  type = map(object({
    cidr_block        = string
    availability_zone = optional(string)
    tags              = optional(map(string), {})
  }))
}

variable "route" {
  type        = string
  description = "Route CIDR block"
}