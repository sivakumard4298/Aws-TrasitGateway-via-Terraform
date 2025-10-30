# --- Mumbai EC2 Outputs ---
output "mumbai_ec2_public_ip" {
  description = "Public IP of the Mumbai EC2 instance"
  value       = aws_instance.vpc1_ec2.public_ip
}

output "mumbai_ec2_private_ip" {
  description = "Private IP of the Mumbai EC2 instance"
  value       = aws_instance.vpc1_ec2.private_ip
}

# --- Virginia EC2 Outputs ---
output "virginia_ec2_public_ip" {
  description = "Public IP of the Virginia EC2 instance"
  value       = aws_instance.vpc2_ec2.public_ip
}

output "virginia_ec2_private_ip" {
  description = "Private IP of the Virginia EC2 instance"
  value       = aws_instance.vpc2_ec2.private_ip
}
