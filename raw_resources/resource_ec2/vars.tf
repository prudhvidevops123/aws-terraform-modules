variable "tags" {
  type = map(string)
  default = {
    Environment = "Test"
    Created_by  = "Terraform-AWS"
  }
  description = "Tags to be applied to resources"
}
variable "security_cidr" {
  type        = string
  default     = "0.0.0.0/0"
  description = "Security Group CIDR block"
}
variable "from_to_port" {
  type        = number
  default     = 22
  description = "From and To port for security group"
}
variable "ip_protocol" {
  type        = string
  default     = "tcp"
  description = "IP Protocol for security group"
}
variable "key_name" {
  type        = string
  default     = "manual-key-pair"
  description = "Key pair name for EC2 instance"
}
variable "ami_id" {
  type        = string
  default     = "ami-0532be01f26a3de55"
  description = "AMI ID for EC2 instance"
}
variable "aws_instance" {
  type        = string
  default     = "t2.micro"
  description = "EC2 instance type"
}
