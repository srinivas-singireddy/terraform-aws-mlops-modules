output "vpc_id" {
  description = "ID of the VPC."
  value       = aws_vpc.this.id
}

output "vpc_cidr" {
  description = "CIDR block of the VPC."
  value       = aws_vpc.this.cidr_block
}

output "public_subnet_ids" {
  description = "IDs of the public subnets, in the order of public_subnet_cidrs."
  value       = aws_subnet.public[*].id
}

output "private_subnet_ids" {
  description = "IDs of the private subnets, in the order of private_subnet_cidrs."
  value       = aws_subnet.private[*].id
}

output "nat_gateway_id" {
  description = "ID of the shared NAT gateway."
  value       = aws_nat_gateway.this.id
}

output "nat_eip" {
  description = "Public IP of the NAT gateway (egress IP of the private subnets)."
  value       = aws_eip.nat.public_ip
}