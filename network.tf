

# VPC
resource "aws_vpc" "main" {
  cidr_block = "10.0.0.0/16"
}

#Subnet

resource "aws_subnet" "public_subnet" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = "10.0.1.0/24"
  map_public_ip_on_launch = true
}

#Internet Gateway

resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.main.id
}

#Routing Table

resource "aws_route_table" "public_rt" {
  vpc_id = aws_vpc.main.id
}

#creates route in route_table sends outbound traffic to igw
resource "aws_route" "public_route" {
  route_table_id         = aws_route_table.public_rt.id
  gateway_id             = aws_internet_gateway.igw.id
  destination_cidr_block = "0.0.0.0/0"
}

# Associate subnet to route_table
resource "aws_route_table_association" "public_rt_assoc" {
  subnet_id      = aws_subnet.public_subnet.id
  route_table_id = aws_route_table.public_rt.id
}

resource "aws_security_group" "my_sg" {
  name        = "my_security_group"
  description = "Security Group for EC2 instance"
  vpc_id      = aws_vpc.main.id
	
# Inbound traffic
	ingress {
		from_port    = 22
		to_port      = 22
		protocol     = "tcp"
		cidr_blocks  = ["0.0.0.0/0"]
		description  = "SSH Open"
              }
	ingress {
		from_port    = 80
		to_port      = 80
		protocol     = "tcp"
		cidr_blocks  = ["0.0.0.0/0"]
		description  = "HTTP Open"
	}
	
# Outbound Traffic
	egress {
                from_port   = 0
                to_port     = 0
                protocol    = "-1"
                cidr_blocks = ["0.0.0.0/0"]
                description = "Allow access open outbound"
        }
  tags = {
    Name = "allow_sg"
  }
}
