module "custom_ec2" {
  source  = "terraform-aws-modules/ec2-instance/aws"
  version = "~> 6.0"

  name          = var.name
  ami           = var.ami
  instance_type = var.instance_type

  key_name                    = var.key_name
  monitoring                  = var.monitoring
  associate_public_ip_address = var.associate_public_ip_address

  subnet_id              = var.subnet_id
  vpc_security_group_ids = var.vpc_security_group_ids

  # IAM
  create_iam_instance_profile = var.create_iam_instance_profile
  iam_role_name               = var.iam_role_name
  iam_role_policies           = var.iam_role_policies

  # Storage
  root_block_device = var.root_block_device

  # User data
  user_data = var.user_data

  tags = var.tags
}
