resource "aws_subnet" "private_subnet" {
    count =  length(var.private_cidr_block)
    vpc_id = "${aws_vpc.default.id}"
    cidr_block = "${element(var.private_cidr_block, count.index)}"
    availability_zone = "${element(var.azs, count.index)}"

    tags = {
        Name = "${var.private_subnet_name}-${count.index+1}"
        Owner = local.Owner
        Costcentre = local.Costcentre
        Team = local.Team
        environment = "${var.environment}"
    }
}