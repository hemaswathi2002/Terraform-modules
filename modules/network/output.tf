output vpc_name {
    value = var.vpc_name
}

output vpc_id {
    value = aws_vpc.default.id
}

output environment {
    value = var.environment
}

output private_subnet {
    value = aws_subnet.private_subnet[*].id
}

output public_subnet {
    value = aws_subnet.private_subnet[*].id
}