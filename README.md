# Project Bedrock
## Architecture
![Architecture](architecture.png)
VPC 10.0.0.0/16, 2 public and 2 private subnets across us-east-1a and us-east-1b, one NAT gateway, EKS 1.37 with 3 t3.medium nodes, ElastiCache Redis for cart, ECR images, ALB ingress, Secrets Manager, GitHub Actions OIDC.
## Prerequisites
Git, Docker, Terraform 1.11+, AWS CLI v2, kubectl, Helm 3, jq. AWS account in us-east-1.
## Rehearsal on the AWS Emulator
Start the emulator, set AWS_ENDPOINT_URL and emulator credentials, create terraform/emulator_override.tf with local backend, then terraform init and apply with -var-file=emulator.tfvars, then plan again. Evidence in evidence/emulator-apply.txt and evidence/emulator-replan.txt.
## Deploy
Create state bucket bedrock-tfstate-bar0260265, terraform init and apply in terraform/, build and push 11 images to ECR, install AWS Load Balancer Controller, helm upgrade --install onlineboutique ./helm-chart -n online-boutique -f helm/values-eks.yaml with images.repository, images.tag and cartDatabase.connectionString from Secrets Manager, then kubectl apply -f k8s/ingress.yaml.
## Pipeline
GitHub Actions OIDC role bedrock-github-actions. terraform.yml plans on pull requests and applies on main with production environment approval. deploy.yml builds 11 linux/amd64 images tagged with commit SHA, pushes to ECR, deploys Helm, applies Ingress and checks /_healthz returns 200.
## Teardown
1. kubectl delete -f k8s/ingress.yaml, then wait until the ALB is gone.
2. helm uninstall kps -n monitoring, helm uninstall onlineboutique -n online-boutique and helm uninstall aws-load-balancer-controller -n kube-system.
3. terraform destroy.
4. Delete the access key of bedrock-dev-view, then empty and delete the state bucket.
