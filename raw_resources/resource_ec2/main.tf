resource "aws_security_group" "allow_tls" {
  name        = "allow_tls"
  description = "Allow TLS inbound traffic and all outbound traffic"
  vpc_id      = aws_vpc.main.id

  tags = var.tags
}

resource "aws_vpc_security_group_ingress_rule" "allow_tls_ipv4" {
  security_group_id = aws_security_group.allow_tls.id
  cidr_ipv4         = var.security_cidr
  from_port         = var.from_to_port
  ip_protocol       = var.ip_protocol
  to_port           = var.from_to_port
}


data "aws_key_pair" "existing" {
  key_name = var.key_name
}

resource "aws_instance" "web" {
  ami           = var.ami_id
  instance_type = var.aws_instance
  subnet_id     = aws_subnet.main.id

  key_name                    = data.aws_key_pair.existing.key_name
  associate_public_ip_address = true
  vpc_security_group_ids      = [aws_security_group.allow_tls.id]

  tags = { Name = "web" }
}
output "public_ip" {
  value       = aws_instance.web.public_ip
  sensitive   = false
  description = "description"
  depends_on  = [aws_instance.web]
}