variable "project_name" {
  description = "Noms des ressources"
  type        = string
}

variable "subnet_ids" {
  description = "Liste des sous-reseaux du subnet group"
  type        = list(string)
}

variable "security_group_id" {
  description = "ID du security group de la BDD"
  type        = string
}

variable "db_name" {
  description = "Nom de la BDD Wordpress"
  type        = string
}

variable "db_username" {
  description = "Utilisateur admin de la BDD"
  type        = string
}

variable "db_password" {
  description = "Mot de passe de la BDD"
  type        = string
  sensitive   = true
}