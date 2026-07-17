module "prod_vpc_1" {
  source = "../modules/network"
  vpc_cidr = "10.0.0.0/16"
  vpc_name = "prod-vpc-1"
  public_cidr_block = ["10.0.1.0/24", "10.0.2.0/24"]
  private_cidr_block = ["10.0.10.0/24", "10.0.11.0/24"]
  azs = ["us-east-1a", "us-east-1b"]
  environment = "Production"
  private_subnet_name = "prod-private-subnet"
  public_subnet_name = "prod-public-subnet"
  main_routing_table_public = "prod-vpc-1-public"
  main_routing_table_private = "prod-vpc-1-private"
}

module "prod_sg_1" {
   source = "../modules/sg"
   vpc_name = module.prod_vpc_1.vpc_name
   vpc_id = module.prod_vpc_1.vpc_id
   ingress_rules = [80,443,22,8080,3306]
   sg_name = module.prod_vpc_1.vpc_name
}
