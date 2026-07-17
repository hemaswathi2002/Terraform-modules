variable "vpc_name" {}
variable "vpc_id" {}
variable "sg_name" {}
variable "ingress_rules" {
  type = list(number)
}
