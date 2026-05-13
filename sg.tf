resource "aws_security_group" "sg_public" {
  name        = "s.g.public"
  description = "s.g.public inbound traffic and all outbound traffic"
  vpc_id      = aws_vpc.kritika.id
#   subnet_id   = aws_subnet.public.id

  tags = {
    Name = "security-group-public"
  }
}

resource "aws_vpc_security_group_ingress_rule" "sg_public_ipv4" {
  security_group_id = aws_security_group.sg_public.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 22
  ip_protocol       = "tcp"
  to_port           = 22
}
resource "aws_vpc_security_group_ingress_rule" "sg_public_http" {
  security_group_id = aws_security_group.sg_public.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 80
  to_port           = 80
  ip_protocol       = "tcp"
}
resource "aws_vpc_security_group_egress_rule" "sg_public_ipv4" {
  security_group_id = aws_security_group.sg_public.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1" # semantically equivalent to all ports
}

resource "aws_security_group" "sg_private" {
  name        = "s.g.private"
  description = "s.g.private inbound traffic and all outbound traffic"
  vpc_id      = aws_vpc.kritika.id

  tags = {
    Name = "security-group-private"
  }
}

resource "aws_vpc_security_group_ingress_rule" "sg_private_ipv4" {
  security_group_id = aws_security_group.sg_private.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 22
  ip_protocol       = "tcp"
  to_port           = 22
}

resource "aws_vpc_security_group_egress_rule" "sg_private_ipv4" {
  security_group_id = aws_security_group.sg_private.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1" 
}

resource "aws_security_group" "jenkins_sg" {
  name        = "jenkins sg"
  description = "jenkins sg inbound traffic and all outbound traffic"
  vpc_id      = aws_vpc.kritika.id
#   subnet_id   = aws_subnet.public.id

  tags = {
    Name = "Jenkins-Sg-public"
  }
}

resource "aws_vpc_security_group_ingress_rule" "New_sg_ipv4" {
  security_group_id = aws_security_group.jenkins_sg.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 22
  ip_protocol       = "tcp"
  to_port           = 22
}
resource "aws_vpc_security_group_ingress_rule" "New_sg_http" {
  security_group_id = aws_security_group.jenkins_sg.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 8080
  to_port           = 8080
  ip_protocol       = "tcp"          
}
resource "aws_vpc_security_group_egress_rule" "New_sg_ipv4" {
  security_group_id = aws_security_group.jenkins_sg.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1" # semantically equivalent to all ports
}
