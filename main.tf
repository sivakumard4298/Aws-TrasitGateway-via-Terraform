# --- VPC1 (Mumbai) ---
resource "aws_vpc" "dsk-vpc1" {
  provider   = aws.mumbai
  cidr_block = "10.0.0.0/16"
  enable_dns_support   = true
  enable_dns_hostnames = true
  tags = { Name = "VPC1-Mumbai" }
}

resource "aws_subnet" "vpc1_subnet1" {
  provider                = aws.mumbai
  vpc_id                  = aws_vpc.dsk-vpc1.id
  cidr_block              = "10.0.1.0/24"
  availability_zone       = "ap-south-1a"
  map_public_ip_on_launch = true
  tags = { Name = "VPC1-Subnet" }
}

resource "aws_internet_gateway" "vpc1_igw" {
  provider = aws.mumbai
  vpc_id   = aws_vpc.dsk-vpc1.id
  tags = { Name = "VPC1-IGW" }
}

# --- VPC2 (Tokyo) ---
resource "aws_vpc" "vpc2" {
  provider   = aws.n_virginia
  cidr_block = "10.1.0.0/16"
  enable_dns_support   = true
  enable_dns_hostnames = true
  tags = { Name = "VPC2-us-east-1" }
}

resource "aws_subnet" "vpc2_subnet" {
  provider                = aws.n_virginia
  vpc_id                  = aws_vpc.vpc2.id
  cidr_block              = "10.1.1.0/24"
  availability_zone       = "us-east-1a"
  map_public_ip_on_launch = true
  tags = { Name = "VPC2-Subnet" }
}

resource "aws_internet_gateway" "vpc2_igw" {
  provider = aws.n_virginia
  vpc_id   = aws_vpc.vpc2.id
  tags = { Name = "VPC2-IGW" }
}
