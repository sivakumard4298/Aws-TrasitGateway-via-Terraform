# Security Group - allow ping + SSH + ICMP
resource "aws_security_group" "vpc1_sg" {
  provider = aws.mumbai
  name        = "vpc1-sg"
  vpc_id      = aws_vpc.dsk-vpc1.id
  description = "Allow SSH, ICMP, HTTP"
  
  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = -1
    to_port     = -1
    protocol    = "icmp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = { Name = "VPC1-SG" }
}

resource "aws_security_group" "vpc2_sg" {
  provider = aws.n_virginia
  name        = "vpc2-sg"
  vpc_id      = aws_vpc.vpc2.id
  description = "Allow SSH, ICMP, HTTP"
  
  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = -1
    to_port     = -1
    protocol    = "icmp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = { Name = "VPC2-SG" }
}

