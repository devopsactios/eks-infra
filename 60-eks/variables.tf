variable "project" {
    default = "roboshop"
  
}

variable "environment" {
    default = "dev"
  
}


variable "eks_version" {
  default = "1.34"
}

variable "public_access_cidrs" {
  description = "Allowed CIDR blocks for EKS public API access"
  type        = list(string)
}
