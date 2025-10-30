# --- Mumbai Route Table ---
resource "aws_route_table" "vpc1_rt" {
  provider = aws.mumbai
  vpc_id   = aws_vpc.dsk-vpc1.id
  tags = { Name = "VPC1-RouteTable" }
}

# Associate subnet
resource "aws_route_table_association" "vpc1_assoc" {
  provider       = aws.mumbai
  subnet_id      = aws_subnet.vpc1_subnet1.id
  route_table_id = aws_route_table.vpc1_rt.id
}

# Internet route
resource "aws_route" "vpc1_internet_route" {
  provider                = aws.mumbai
  route_table_id          = aws_route_table.vpc1_rt.id
  destination_cidr_block  = "0.0.0.0/0"
  gateway_id              = aws_internet_gateway.vpc1_igw.id
}

# --- virginia Route Table ---
resource "aws_route_table" "vpc2_rt" {
  provider = aws.n_virginia
  vpc_id   = aws_vpc.vpc2.id
  tags = { Name = "VPC2-RouteTable" }
}

resource "aws_route_table_association" "vpc2_assoc" {
  provider       = aws.n_virginia
  subnet_id      = aws_subnet.vpc2_subnet.id
  route_table_id = aws_route_table.vpc2_rt.id
}

resource "aws_route" "vpc2_internet_route" {
  provider                = aws.n_virginia
  route_table_id          = aws_route_table.vpc2_rt.id
  destination_cidr_block  = "0.0.0.0/0"
  gateway_id              = aws_internet_gateway.vpc2_igw.id
}
