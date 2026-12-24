variable "project" {
    default = "roboshop"
  
}

variable "environment" {
    default = "dev"
  
}



variable "sg_names" {
    type = list
    default = [
        "bastion", "eks_control_plane","eks_node"

    ]
  
}