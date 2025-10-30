# Mumbai TGW
resource "aws_ec2_transit_gateway" "dsk-tgw_mumbai" {
  provider = aws.mumbai
  amazon_side_asn = 64512
  auto_accept_shared_attachments  = "enable"
  default_route_table_association = "enable"
  default_route_table_propagation = "enable"
  tags = { Name = "TGW-Mumbai" }
}

# Virginia TGW
resource "aws_ec2_transit_gateway" "Tgw_Virginia" {
  provider = aws.n_virginia
  amazon_side_asn = 64513
  auto_accept_shared_attachments  = "enable"
  default_route_table_association = "enable"
  default_route_table_propagation = "enable"
  tags = { Name = "TGW-Tokyo" }
}

# Peering Request (Mumbai → Virginia)
resource "aws_ec2_transit_gateway_peering_attachment" "peer_request" {
  provider                    = aws.mumbai
  transit_gateway_id           = aws_ec2_transit_gateway.dsk-tgw_mumbai.id
  peer_transit_gateway_id      = aws_ec2_transit_gateway.Tgw_Virginia.id
  peer_region                  = "us-east-1"
  tags = { Name = "TGW-Peering-Mumbai-to-Virginia" }
}

# Peering Accept (Virginia)
resource "aws_ec2_transit_gateway_peering_attachment_accepter" "peer_accept" {
  provider                      = aws.n_virginia
  transit_gateway_attachment_id = aws_ec2_transit_gateway_peering_attachment.peer_request.id
  tags = { Name = "TGW-Peering-Virginia-Accept" }
}
