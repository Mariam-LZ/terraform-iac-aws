# Infrastructure WordPress sur AWS — Terraform

## Contexte

Projet réalisé dans le cadre d'une formation DevOps chez Liora (DataScientest), consistant à construire, déployer et automatiser le déploiement d'une infrastructure cloud hébergeant un site WordPress, en Infrastructure as Code avec Terraform.

## Objectif

Provisionner automatiquement sur AWS (région Paris, eu-west-3) une architecture complète et reproductible hébergeant un site WordPress, segmentée en modules Terraform réutilisables.

## Architecture technique

| Composant | Technologie |
|---|---|
| Région | AWS Paris (eu-west-3) |
| Serveur web | EC2 t3.micro (Amazon Linux 2) |
| Base de données | RDS MySQL db.t3.micro, Multi-AZ |
| Stockage persistant | Volume EBS 10 Go |
| Réseau | VPC, sous-réseaux, Internet Gateway, routing |
| Sécurité | Security groups (HTTP/SSH et MySQL) |
| Provisioning applicatif | user_data + templatefile |

La base est déployée en Multi-AZ (primaire + standby sur 2 zones de disponibilité). L'instance EC2 et son volume EBS sont garantis dans la même zone.

## Structure du projet

```
├── modules/
│   ├── networking/   # VPC, subnets, IGW, routing, security groups
│   ├── ec2/          # Serveur web + AMI dynamique + provisioning
│   ├── rds/          # Base de données MySQL managée (Multi-AZ)
│   └── ebs/          # Disque de persistance + attachement
├── main.tf           # Orchestration des modules
├── variables.tf      # Variables globales
└── install_wordpress.sh
```

## Réalisations

- Architecture stackée en 4 modules Terraform réutilisables
- AMI et zones de disponibilité récupérées dynamiquement (data sources)
- Base de données managée hautement disponible (RDS Multi-AZ)
- Provisioning automatique de WordPress via templatefile
- Aucun mot de passe en dur (variables sensibles + TF_VAR)
- Déploiement reproductible et validé (14 ressources, site accessible en HTTP)

## Stack technique

- **Terraform** : Infrastructure as Code, langage HCL
- **AWS** : EC2, RDS, EBS, VPC
- **WordPress / Apache / PHP / MySQL** : stack applicative

## Déploiement

```bash
export TF_VAR_db_password="Mdp2026!"
terraform init
terraform plan
terraform apply
```