module "dev_vpc_1" {
  source = "../modules/network"
  vpc_cidr = "10.0.0.0/16"
  vpc_name = "dev-vpc-1"
  public_cidr_block = ["10.0.1.0/24", "10.0.2.0/24"]
  private_cidr_block = ["10.0.10.0/24", "10.0.11.0/24"]
  azs = ["us-east-1a", "us-east-1b"]
  environment = "Development"
  public_subnet_name = "dev-public-subnet"
  private_subnet_name = "dev-private-subnet"
  main_routing_table_public = "dev-vpc-1-public"
  main_routing_table_private = "dev-vpc-1-private"
}
