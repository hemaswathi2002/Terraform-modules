resource "aws_instance" "private-server" {
  count = "${var.environment == "prod" ? 3 : 1}"

  ami                         = lookup(var.amis, var.aws_region)
  instance_type               = "t3.micro"
  subnet_id                   = element(var.private_subnet, count.index)
  vpc_security_group_ids       = [var.sg_id]
  associate_public_ip_address  = false
   tags = {
    Name        = "Private-Server-${count.index + 1}"
    environment = var.environment
  }
}
