#!/bin/bash
set -e

# --- Installation des paquets ---
yum update -y
amazon-linux-extras enable php8.0
yum install -y httpd php php-mysqlnd wget

# --- Demarrage du serveur web ---
systemctl start httpd
systemctl enable httpd

# --- Telechargement et deploiement de WordPress ---
cd /tmp
wget https://wordpress.org/latest.tar.gz
tar -xzf latest.tar.gz
cp -r wordpress/* /var/www/html/

# --- Configuration de WordPress ---
cd /var/www/html
cp wp-config-sample.php wp-config.php

sed -i "s/database_name_here/${db_name}/" wp-config.php
sed -i "s/username_here/${db_user}/" wp-config.php
sed -i "s/password_here/${db_password}/" wp-config.php
sed -i "s/localhost/${db_host}/" wp-config.php

# --- Permissions ---
chown -R apache:apache /var/www/html
systemctl restart httpd