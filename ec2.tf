# resource "aws_instance" "kritika" {
#   ami                         = "ami-0eb38b817b93460ac"
#   instance_type               = "t3.micro"
#   subnet_id                   = aws_subnet.public.id
#   key_name                    = "key"
#   associate_public_ip_address = true
#   security_groups = [aws_security_group.sg_public.id]

#   tags = {
#     Name = "PUBLIC-EC2"
#   }
# }

# resource "aws_instance" "kritika_1" {
#   ami           = "ami-0eb38b817b93460ac"
#   instance_type = "t3.micro"
#   subnet_id     = aws_subnet.private.id
#   key_name      = "key"
#   security_groups = [aws_security_group.sg_private.id]
#   tags = {
#     Name = "PRIVATE-EC2"
#   }
# }

resource "aws_instance" "ec2" {
  ami                         = "ami-0eb38b817b93460ac"
  instance_type               = "t3.micro"
  subnet_id                   = aws_subnet.public.id
  key_name                    = "key"
  associate_public_ip_address = true
  security_groups =     [aws_security_group.jenkins_sg.id]

  tags = {
    Name = "PUBLIC-2"
  }
}