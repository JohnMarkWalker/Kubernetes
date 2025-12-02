# eks cluster role
resource "aws_iam_role" "tf_eks_cluster_role" {
  name = var.eks_cluster_role_name
  assume_role_policy = jsonencode({
    "Version" : "2012-10-17",
    "Statement" : [
      {
        "Effect" : "Allow",
        "Action" : "sts:AssumeRole",
        "Principal" : {
          "Service" : "eks.amazonaws.com"
        }
      }
    ]
  })
}

resource "aws_iam_role_policy_attachment" "tf_eks_policyattach1" {
  role       = aws_iam_role.tf_eks_cluster_role.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonEKSClusterPolicy"
}

# eks node group role
resource "aws_iam_role" "tf_eks_node_group_role" {
  name = var.eks_node_group_role_name
  assume_role_policy = jsonencode({
    "Version" : "2012-10-17",
    "Statement" : [
      {
        "Effect" : "Allow",
        "Action" : "sts:AssumeRole",
        "Principal" : {
          "Service" : "ec2.amazonaws.com"
        }
      }
    ]
  })
}

resource "aws_iam_role_policy_attachment" "tf_eks_policyattach2" {
  role       = aws_iam_role.tf_eks_node_group_role.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryReadOnly"
}

resource "aws_iam_role_policy_attachment" "tf_eks_policyattach3" {
  role       = aws_iam_role.tf_eks_node_group_role.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonEKS_CNI_Policy"
}

resource "aws_iam_role_policy_attachment" "tf_eks_policyattach4" {
  role       = aws_iam_role.tf_eks_node_group_role.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonEKSWorkerNodePolicy"
}

# eks cluster
resource "aws_eks_cluster" "tf_eks_cluster" {
  name     = var.cluster_name
  role_arn = aws_iam_role.tf_eks_cluster_role.arn

  vpc_config {
    endpoint_public_access = true
    subnet_ids = [
      var.subnet1,
      var.subnet2,
      var.subnet3
    ]
  }

  depends_on = [aws_iam_role_policy_attachment.tf_eks_policyattach1]
}

# node group
resource "aws_eks_node_group" "tf_eks_node_group" {
  node_group_name = var.node_group_name
  node_role_arn   = aws_iam_role.tf_eks_node_group_role.arn
  cluster_name    = aws_eks_cluster.tf_eks_cluster.name
  ami_type        = "AL2023_x86_64_STANDARD"
  instance_types  = ["t2.medium"]

  scaling_config {
    max_size     = 4
    min_size     = 1
    desired_size = 3
  }

  subnet_ids = [
    var.subnet1,
    var.subnet2,
    var.subnet3
  ]

  depends_on = [
    aws_eks_cluster.tf_eks_cluster,
    aws_iam_role_policy_attachment.tf_eks_policyattach2,
    aws_iam_role_policy_attachment.tf_eks_policyattach3,
    aws_iam_role_policy_attachment.tf_eks_policyattach4
  ]
}