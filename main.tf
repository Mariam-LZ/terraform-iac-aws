terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

# --- Module reseau ---
module "networking" {
  source       = "./modules/networking"
  project_name = var.project_name
}

# --- Module base de donnees ---
module "rds" {
  source            = "./modules/rds"
  project_name      = var.project_name
  subnet_ids        = module.networking.public_subnet_ids
  security_group_id = module.networking.rds_security_group_id
  db_name           = var.db_name
  db_username       = var.db_username
  db_password       = var.db_password
}

# --- Module serveur web ---
module "ec2" {
  source            = "./modules/ec2"
  project_name      = var.project_name
  subnet_id         = module.networking.public_subnet_ids[0]
  security_group_id = module.networking.web_security_group_id
  db_endpoint       = module.rds.db_endpoint
  db_name           = var.db_name
  db_username       = var.db_username
  db_password       = var.db_password
}

# --- Module disque EBS ---
module "ebs" {
  source            = "./modules/ebs"
  project_name      = var.project_name
  availability_zone = module.ec2.availability_zone
  instance_id       = module.ec2.instance_id
}

# --- Affichage de l'IP publique a la fin du deploiement ---
output "wordpress_url" {
  description = "Adresse pour acceder a Wordpress"
  value       = "http://${module.ec2.public_ip}"
}