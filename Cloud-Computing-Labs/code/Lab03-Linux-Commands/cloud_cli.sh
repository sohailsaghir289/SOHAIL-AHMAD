#!/bin/bash
# Module I / Task 10 - cloud CLIs (Sohail Saghir)
# Requires the CLI to be installed and logged in.

# AWS
aws configure
aws s3 ls
aws ec2 describe-instances --query "Reservations[].Instances[].[InstanceId,InstanceType,State.Name]" --output table

# Google Cloud
# gcloud storage ls
# gcloud compute instances list

# Azure
# az storage account list -o table
# az vm list -o table

# Containers / Kubernetes
docker ps -a
# kubectl get pods -n default
