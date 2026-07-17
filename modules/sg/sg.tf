resource "aws_security_group" "web_sg" {
  name        = "${var.vpc_name}-web-sg"
  description = "Security Group for Web Server"
  vpc_id      = var.vpc_id

  dynamic "ingress" {
  for_each = var.ingress_rules

  content {
    description = "Port ${ingress.value}"
    from_port   = ingress.value
    to_port     = ingress.value
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = var.sg_name
  }
}