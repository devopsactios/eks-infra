terraform {
  required_version = ">= 1.10.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }

    helm = {
      source  = "hashicorp/helm"
      version = "~> 3.0"
    }

    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = "~> 3.0"
    }
  }
}

# AWS provider
provider "aws" {
  region = var.region
}

# Helm provider
provider "helm" {
  kubernetes = {
    host = data.aws_eks_cluster.existing.endpoint

    cluster_ca_certificate = base64decode(
      data.aws_eks_cluster.existing.certificate_authority[0].data
    )

    exec = {
      api_version = "client.authentication.k8s.io/v1beta1"
      command     = "aws"

      args = [
        "eks",
        "get-token",
        "--cluster-name",
        var.cluster_name,
        "--region",
        var.region
      ]
    }
  }
}

# Kubernetes provider
provider "kubernetes" {
  host = data.aws_eks_cluster.existing.endpoint

  cluster_ca_certificate = base64decode(
    data.aws_eks_cluster.existing.certificate_authority[0].data
  )

  exec {
    api_version = "client.authentication.k8s.io/v1beta1"
    command     = "aws"

    args = [
      "eks",
      "get-token",
      "--cluster-name",
      var.cluster_name,
      "--region",
      var.region
    ]
  }
}