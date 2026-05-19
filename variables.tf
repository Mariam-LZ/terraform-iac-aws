variable "aws_region" {
  description = "Region AWS de deploiement"
  type        = string
  default     = "eu-west-3"
}

variable "project_name" {
  description = "Nom des ressources"
  type        = string
  default     = "mariam-exam"
}

variable "db_name" {
  description = "Nom de la BDD Wordpress"
  type        = string
  default     = "wordpress"
}

variable "db_username" {
  description = "Utilisateur administrateur de la base"
  type        = string
  default     = "admin"
}

variable "db_password" {
  description = "Mot de passe de la BDD"
  type        = string
  sensitive   = true
}