output "eks_cluster_name" {
  description = "The name of the EKS cluster"
  value       = module.custom_eks.cluster_name
}