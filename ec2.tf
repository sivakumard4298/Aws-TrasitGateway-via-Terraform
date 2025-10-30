
# EC2 Instances 1 Mumbai
resource "aws_instance" "vpc1_ec2" {
  provider = aws.mumbai
  ami           = "ami-02d26659fd82cf299"  # Amazon Linux 2 (Mumbai)
  instance_type = "t3.micro"
  subnet_id     = aws_subnet.vpc1_subnet1.id
  vpc_security_group_ids = [aws_security_group.vpc1_sg.id]
  key_name      = "Mumbai-key"
  tags = { Name = "Mumbai-EC2" }
}
# EC2 Instance 2 Virginia
resource "aws_instance" "vpc2_ec2" {
  provider = aws.n_virginia
  ami           = "ami-0360c520857e3138f"  # Amazon Linux 2 (Virginia)
  instance_type = "t3.micro"
  subnet_id     = aws_subnet.vpc2_subnet.id
  vpc_security_group_ids = [aws_security_group.vpc2_sg.id]
  key_name      = "dsk-key"
  tags = { Name = "Virginia-EC2" }
}
