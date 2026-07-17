module "dev_ec2"{
  source = "../modules/compute"
  environment = module.dev_vpc_1.environment
  aws_region = var.aws_region
  amis = {
  us-east-1 = "ami-0b6d9d3d33ba97d99"
  us-east-2 = "ami-0e5497a77ef21b5ac"
  }
  private_subnet= module.dev_vpc_1.private_subnet
  public_subnet= module.dev_vpc_1.public_subnet
  sg_id = module.dev_sg_1.sg_id
}

