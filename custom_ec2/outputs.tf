output "id" {
  description = "The ID of the instance"
  value       = module.custom_ec2.id
}

output "arn" {
  description = "The ARN of the instance"
  value       = module.custom_ec2.arn
}

output "public_ip" {
  description = "The public IP address assigned to the instance"
  value       = module.custom_ec2.public_ip
}

output "private_ip" {
  description = "The private IP address assigned to the instance"
  value       = module.custom_ec2.private_ip
}

output "instance_state" {
  description = "The state of the instance"
  value       = module.custom_ec2.instance_state
}

output "security_group_id" {
  description = "The ID of the security group created by the module"
  value       = module.custom_ec2.security_group_id
}
