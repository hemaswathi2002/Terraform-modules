variable "vpc_cidr" {}
variable "vpc_name" {}
variable "public_cidr_block" { type = list(string)}
variable "private_cidr_block" {type = list(string)}
variable "azs" {}
variable "environment" {}
variable "main_routing_table_public" {}
variable "main_routing_table_private" {}
variable "private_subnet_name" {}
variable "public_subnet_name" {}
