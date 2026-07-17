
resource "aws_subnet" "public_subnet" {
    count = length(var.public_cidr_block)
    vpc_id = "${aws_vpc.default.id}"
    cidr_block = "${element(var.public_cidr_block, count.index+1)}"
    availability_zone = "${element(var.azs, count.index)}"

    tags = {
        Name = "${var.public_subnet_name}-${count.index+1}"
        Owner = local.Owner
        Costcentre = local.Costcentre
        Team = local.Team
        environment = "${var.environment}"
    }
}