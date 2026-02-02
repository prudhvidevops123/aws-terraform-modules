variable "name" {
  type        = string
  default     = ""
  description = "eks cluster name"
}
variable "kubernetes_version" {
  type        = string
  default     = ""
  description = "eks kubernetes version"
}
variable "addons" {
  type        = map(any)
  default     = {}
  description = "eks addons"
}
variable "endpoint_public_access" {
  type        = bool
  default     = true
  description = "eks endpoint public access"
}
variable "enable_cluster_creator_admin_permissions" {
  type        = bool
  default     = true
  description = "enable cluster creator admin permissions"
}
variable "vpc_id" {
  type        = string
  default     = ""
  description = "vpc id"
}
variable "subnet_ids" {
  type        = list(string)
  default     = []
  description = "subnet ids"
}
variable "control_plane_subnet_ids" {
  type        = list(string)
  default     = []
  description = "control plane subnet ids"
}
variable "eks_managed_node_groups" {
  type        = map(any)
  default     = {}
  description = "eks managed node groups"
}
variable "tags" {
  type        = map(string)
  default     = {}
  description = "tags to be applied to resources"
}