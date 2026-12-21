resource "aws_instance" "web" {
  ami           = var.ami
  instance_type = "t3.micro"
  vpc_security_group_ids = [aws_security_group.web.id]

  tags = {
    Name = "web"
  }
}

resource "aws_security_group" "web" {
  name = var.SG

  tags = {
    Name = "web"
  }
}

resource "aws_vpc_security_group_ingress_rule" "allow_all_traffic" {
  security_group_id = aws_security_group.web.id
  cidr_ipv4         = var.cidr
  ip_protocol       = "-1" # semantically equivalent to all ports
}

resource "aws_vpc_security_group_egress_rule" "allow_all_traffic_ipv4" {
  security_group_id = aws_security_group.web.id
  cidr_ipv4         = var.cidr
  ip_protocol       = "-1" # semantically equivalent to all ports
}