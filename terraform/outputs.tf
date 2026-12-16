output "region" {
  value = "us-east-1"
}

output "cluster_name" {
  value = aws_eks_cluster.this.name
}

output "cluster_endpoint" {
  value = aws_eks_cluster.this.endpoint
}

output "vpc_id" {
  value = aws_vpc.this.id
}

output "ecr_repository_prefix" {
  value = "${data.aws_caller_identity.current.account_id}.dkr.ecr.us-east-1.amazonaws.com/project-bedrock"
}

output "redis_endpoint" {
  value = aws_elasticache_cluster.cart_redis.cache_nodes[0].address
}

output "redis_secret_name" {
  value = aws_secretsmanager_secret.cart_redis.name
}

output "github_actions_role_arn" {
  value = aws_iam_role.github_actions.arn
}