variable "Project" {
   default = "roboshop"
}

/* variable "environment" {
  
} */

/* variable "Component" {
    default = "cart"
  
} */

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

 variable "sg_name" {
    default = "allow-all"
   
 }

 variable "sg_description" {
    default = "allowing all ports from internet"
   
 }

 variable "instances" {
    default = ["mongodb", "redis", "user", "mysql"]

   
 }

 variable "instance_type" {
   default = {
      dev = "t3.micro"
      prod = "t3.small"
   }
   
 }