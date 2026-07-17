module "dev_sg_1" {
   source = "../modules/sg"
   vpc_name = module.dev_vpc_1.vpc_name
   vpc_id = module.dev_vpc_1.vpc_id
   ingress_rules = ["80", "443", "22", "8080", "3306"]
   sg_name = module.dev_vpc_1.vpc_name
}