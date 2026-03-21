variable "Project" {
   default = "roboshop"
}

variable "environment" {
  default = "dev"
}

variable "Component" {
    default = "cart"
  
}

/* variable "final-name" {
    default = "${var.Project}-${var.environment}-${var.Component}"
  
} */

# ec2 name = cart
# ec2 name = roboshop-dev-cart

variable "common_tags" {
     default = {
      Project = "roboshop"
      Terraform = "true"
     }
   
 }