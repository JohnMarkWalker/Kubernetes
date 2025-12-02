variable "eks_cluster_role_name" {
  type    = string
  default = "tf_eks_cluster_role"
}

variable "cluster_name" {
  type    = string
  default = "tf_eks_cluster"
}

variable "subnet1" {
  type    = string
  default = "subnet-0b4439851dd5df073"
}

variable "subnet2" {
  type    = string
  default = "subnet-03ca1d4a8218d0cc6"
}

variable "subnet3" {
  type    = string
  default = "subnet-0948b618b6c071369"
}

variable "eks_node_group_role_name" {
  type    = string
  default = "tf_eks_node_group_role"
}

variable "node_group_name" {
  type    = string
  default = "tf_eks_node_group"
}