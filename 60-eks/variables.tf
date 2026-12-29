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
  description = "Allowed IP addresses for EKS public endpoint"
  type        = list(string)
}
