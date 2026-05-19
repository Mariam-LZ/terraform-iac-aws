variable "project_name" {
  description = "Nom des ressources"
  type        = string
}

variable "availability_zone" {
  description = "Zone de disponibilite de l'EC2"
  type        = string
}

variable "instance_id" {
  description = "ID de l'instance EC2 attache au volume"
  type        = string
}

variable "volume_size" {
  description = "Taille du disque EBS en Go"
  type        = number
  default     = 10
} 