#!/bin/bash
set -e

echo "Initializing Terraform..."
terraform init

echo "Applying Terraform..."
terraform apply -auto-approve

echo "Waiting for instance to boot..."
sleep 60

echo "Getting public IP..."
export MINECRAFT_IP=$(terraform output -raw public_ip)
echo "Instance IP: $MINECRAFT_IP"

echo "Updating inventory..."
envsubst < ansible/inventory.ini > ansible/inventory_resolved.ini

echo "Running Ansible playbook..."
ansible-playbook -i ansible/inventory_resolved.ini ansible/playbook.yml

echo "Done! Minecraft server is running at $MINECRAFT_IP:25565"
