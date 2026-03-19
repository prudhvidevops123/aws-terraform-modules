variable "name" {
  type        = string
  default     = ""
  description = "Name to be used on EC2 instance created"
}

variable "ami" {
  type        = string
  default     = null
  description = "ID of AMI to use for the instance. If not provided, the module uses the latest Amazon Linux 2023 AMI via SSM"
}

variable "instance_type" {
  type        = string
  default     = "t3.micro"
  description = "The type of instance to start"
}

variable "key_name" {
  type        = string
  default     = null
  description = "Key name of the Key Pair to use for the instance"
}

variable "monitoring" {
  type        = bool
  default     = false
  description = "If true, the launched EC2 instance will have detailed monitoring enabled"
}

variable "associate_public_ip_address" {
  type        = bool
  default     = null
  description = "Whether to associate a public IP address with an instance in a VPC"
}

variable "subnet_id" {
  type        = string
  default     = null
  description = "The VPC Subnet ID to launch in"
}

variable "vpc_security_group_ids" {
  type        = list(string)
  default     = []
  description = "A list of security group IDs to associate with"
}

variable "create_iam_instance_profile" {
  type        = bool
  default     = false
  description = "Whether to create an IAM instance profile"
}

variable "iam_role_name" {
  type        = string
  default     = null
  description = "Name to use on IAM role created"
}

variable "iam_role_policies" {
  type        = map(string)
  default     = {}
  description = "Policies attached to the IAM role"
}

variable "root_block_device" {
  type        = list(any)
  default     = []
  description = "Customize details about the root block device of the instance"
}

variable "user_data" {
  type        = string
  default     = null
  description = "User data to provide when launching the instance"
}

variable "tags" {
  type        = map(string)
  default     = {}
  description = "A mapping of tags to assign to the resource"
}
