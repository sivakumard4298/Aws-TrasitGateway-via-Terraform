# Attachments
resource "aws_ec2_transit_gateway_vpc_attachment" "attach_vpc1" {
  provider           = aws.mumbai
  transit_gateway_id = aws_ec2_transit_gateway.dsk-tgw_mumbai.id
  vpc_id             = aws_vpc.dsk-vpc1.id
  subnet_ids         = [aws_subnet.vpc1_subnet1.id]
  tags = { Name = "Attach-VPC1-Mumbai" }
}

resource "aws_ec2_transit_gateway_vpc_attachment" "attach_vpc2" {
  provider           = aws.n_virginia
  transit_gateway_id = aws_ec2_transit_gateway.Tgw_Virginia.id
  vpc_id             = aws_vpc.vpc2.id
  subnet_ids         = [aws_subnet.vpc2_subnet.id]
  tags = { Name = "Attach-VPC2-Virginia" }
}

# TGW Routing (Mumbai → virginia)
resource "aws_route" "vpc1_to_vpc2" {
  provider                = aws.mumbai
  route_table_id          = aws_route_table.vpc1_rt.id
  destination_cidr_block  = aws_vpc.vpc2.cidr_block
  transit_gateway_id      = aws_ec2_transit_gateway.dsk-tgw_mumbai.id
}

# TGW Routing (virginia → Mumbai)
resource "aws_route" "vpc2_to_vpc1" {
  provider                = aws.n_virginia
  route_table_id          = aws_route_table.vpc2_rt.id
  destination_cidr_block  = aws_vpc.dsk-vpc1.cidr_block
  transit_gateway_id      = aws_ec2_transit_gateway.Tgw_Virginia.id
}
##############################################
# Create Static Route Attach TGW
resource "aws_ec2_transit_gateway_route" "tgw_mumbai_to_virginia" {
  provider                       = aws.mumbai
  destination_cidr_block         = "10.1.0.0/16"
  transit_gateway_route_table_id = aws_ec2_transit_gateway.dsk-tgw_mumbai.association_default_route_table_id
  transit_gateway_attachment_id  = aws_ec2_transit_gateway_peering_attachment.peer_request.id

  depends_on = [ aws_ec2_transit_gateway_peering_attachment_accepter.peer_accept
  ] 
}
resource "aws_ec2_transit_gateway_route" "tgw_virginia_to_mumbai" {
  provider                       = aws.n_virginia
  destination_cidr_block         = "10.0.0.0/16"
  transit_gateway_route_table_id =  aws_ec2_transit_gateway.Tgw_Virginia.association_default_route_table_id
  transit_gateway_attachment_id  = aws_ec2_transit_gateway_peering_attachment_accepter.peer_accept.id

   depends_on = [
    aws_ec2_transit_gateway_peering_attachment.peer_request
  ]
}
