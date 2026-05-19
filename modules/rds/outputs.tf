output "db_endpoint" {
  description = "Adresse de connexion a la BDD"
  value       = aws_db_instance.main.address
}

output "db_name" {
  description = "Nom de la BDD"
  value       = aws_db_instance.main.db_name
}

output "db_username" {
  description = "Utilisateur de la BDD"
  value       = aws_db_instance.main.username
}