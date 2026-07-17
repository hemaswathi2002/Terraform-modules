resource "aws_route_table" "terraform-public" {
    vpc_id = "${aws_vpc.default.id}"

    route {
        cidr_block = "0.0.0.0/0"
        gateway_id = "${aws_internet_gateway.default.id}"
    }

    tags = {
        Name = "${var.main_routing_table_public}"
        Owner = local.Owner
        Costcentre = local.Costcentre
        Team = local.Team
        environment = "${var.environment}"
    }
}

resource "aws_route_table" "terraform-private" {
    vpc_id = "${aws_vpc.default.id}"

    tags = {
        Name = "${var.main_routing_table_private}"
        Owner = local.Owner
        Costcentre = local.Costcentre
        Team = local.Team
        environment = "${var.environment}"
    }
}

resource "aws_route_table_association" "terraform-public" {
  count = length(aws_subnet.public_subnet)
  subnet_id      = "${element(aws_subnet.public_subnet.*.id, count.index)}"
  route_table_id = "${aws_route_table.terraform-public.id}"
}

resource "aws_route_table_association" "terraform-private" {
  count = length(aws_subnet.private_subnet)
  subnet_id      = "${element(aws_subnet.private_subnet.*.id, count.index)}"
  route_table_id = "${aws_route_table.terraform-private.id}"
}
