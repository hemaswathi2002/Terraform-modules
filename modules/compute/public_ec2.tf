resource "aws_instance" "public_server" {

  count = var.environment == "prod" ? 3 : 1

  ami                         = lookup(var.amis, var.aws_region)
  instance_type               = "t3.micro"
  subnet_id                   = var.public_subnet[count.index]
  vpc_security_group_ids       = [var.sg_id]
  associate_public_ip_address = true

  user_data = <<-EOF
#!/bin/bash
sudo apt update -y
sudo apt install nginx -y
echo "<h1>${var.environment}-Server-${count.index + 1}</h1>" > /var/www/html/index.html
sudo systemctl enable nginx
sudo systemctl start nginx
EOF

  tags = {
    Name        = "Public-Server-${count.index + 1}"
    environment = var.environment
  }
}