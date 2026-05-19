variable "project_name" {
  description = "Nom des ressources"
  type        = string
}

variable "instance_type" {
  description = "Type d'instance EC2"
  type        = string
  default     = "t3.micro"
}

variable "subnet_id" {
  description = "Sous-reseau ou placer le serveur web"
  type        = string
}

variable "security_group_id" {
  description = "Security group du serveur web"
  type        = string
}

variable "db_endpoint" {
  description = "Adresse de connexion a la BDD"
  type        = string
}

variable "db_name" {
  description = "Nom de la BDD Wordpress"
  type        = string
}

variable "db_username" {
  description = "Utilisateur de la BDD"
  type        = string
}

variable "db_password" {
  description = "Mot de passe de la BDD"
  type        = string
  sensitive   = true
}