//VPC
//public subnet
//private subnet
//nat gateway
//internet gateway
//route table public
//route table private 


provider "aws" {
  region = "us-east-1"  
}
//VPC CREATED
resource "aws_vpc" "kritika" {
  cidr_block = "10.0.0.0/16"

   tags = {
    Name = "my-vpc"
  }
}

resource "aws_subnet" "public" {
  vpc_id                  = aws_vpc.kritika.id   //PUBLIC SUBNET 
  cidr_block              = "10.0.1.0/24"
  availability_zone       = "us-east-1a"
  map_public_ip_on_launch = true

  tags = {
    Name = "public-subnet-1"
  }
}

resource "aws_route_table" "public" {
  vpc_id = aws_vpc.kritika.id
                                            //PUBLIC ROUTE TABLE
  tags = {
    Name = "public-rt"
  }
}

resource "aws_internet_gateway" "gw" {
  vpc_id = aws_vpc.kritika.id                //INTERNET GATEWAY

  tags = {
    Name = "igw"
  }
}


# Public Route → Internet
resource "aws_route" "public_internet" {
  route_table_id         = aws_route_table.public.id             //CONNECT PUBLIC ROUTE TABLE TO INTERNET GATEWAY
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.gw.id
}

# Associate Public Subnet
resource "aws_route_table_association" "public_assoc" {
  subnet_id      = aws_subnet.public.id                          //ASSOCIATE PUBLIC SUBNET TO PUBLIC ROUTE TABLE
  route_table_id = aws_route_table.public.id
}


resource "aws_subnet" "private" {
  vpc_id                  = aws_vpc.kritika.id                 //PRIVATE SUBNET
  cidr_block              = "10.0.2.0/24"
  availability_zone       = "us-east-1b"
  map_public_ip_on_launch = false

  tags = {
    Name = "private-subnet-1"
  }
}

# Create Private Route Table (THIS WAS MISSING)
resource "aws_route_table" "private" {
  vpc_id = aws_vpc.kritika.id
                                                                    //PRIVATE ROUTE TABLE
  tags = {
    Name = "private-route-table"
  }
}

# Elastic IP for NAT                                          //NAT GATEWAY NEEDS AN ELASTIC IP
resource "aws_eip" "nat" {
  domain = "vpc"
}

# NAT Gateway (MUST be in public subnet)
resource "aws_nat_gateway" "ngw" {                                     //NAT GATEWAY
  allocation_id = aws_eip.nat.id
  subnet_id     = aws_subnet.public.id

  tags = {
    Name = "nat-gateway"
  }

  depends_on = [aws_internet_gateway.gw]
}

# Private Route → NAT
resource "aws_route" "private_internet" {
  route_table_id         = aws_route_table.private.id                     //CONNECT PRIVATE ROUTE TABLE TO NAT GATEWAY
  destination_cidr_block = "0.0.0.0/0"
  nat_gateway_id         = aws_nat_gateway.ngw.id
}

# Associate Private Subnet
resource "aws_route_table_association" "private_assoc" {               //ASSOCIATE PRIVATE SUBNET TO PRIVATE ROUTE TABLE
  subnet_id      = aws_subnet.private.id
  route_table_id = aws_route_table.private.id
}