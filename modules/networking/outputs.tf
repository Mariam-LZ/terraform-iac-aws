output "vpc_id" {
  description = "ID du VPC cree"
  value       = aws_vpc.main.id
}

output "public_subnet_ids" {
  description = "IDs des deux sous-reseaux publics"
  value       = aws_subnet.public[*].id
}

output "availability_zones" {
  description = "Zones de disponibilite utilisees"
  value       = aws_subnet.public[*].availability_zone
}

output "web_security_group_id" {
  description = "ID du security group du serveur web"
  value       = aws_security_group.web.id
}

output "rds_security_group_id" {
  description = "ID du security group de la base de donnees"
  value       = aws_security_group.rds.id
}