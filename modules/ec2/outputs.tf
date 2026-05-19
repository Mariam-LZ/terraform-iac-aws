output "instance_id" {
  description = "ID de l'instance EC2"
  value       = aws_instance.web_instance_mariam.id
}

output "availability_zone" {
  description = "Zone de disponibilite de l'instance EC2"
  value       = aws_instance.web_instance_mariam.availability_zone
}

output "public_ip" {
  description = "Adresse IP publique du serveur web"
  value       = aws_instance.web_instance_mariam.public_ip
}