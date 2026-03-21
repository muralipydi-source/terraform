variable  "ami_id" {
    type = string
    default = "ami-09c813fb71547fc4f"
    description = "AMI ID of the joindevops RHEL"
}

variable  "instance_type" {
    default = "t3.micro"
    
}

variable "ec2_tags"   {
    type = map(string)
  default = {
    Name = "HelloWorld"
    Purpose = "variables-demo"
  }
}
  
variable  "sg_name"  {
    default = "allow-roboshop"
  }

 variable  "sg_description" {
     default = "allowing all ports from internet for roboshop"
  }
   
variable "from_port" {
  default = 0
}

variable "to_port" {
  default = 0
}

variable "cidr_blocks" {
    type = list(string)
    default = ["0.0.0.0/0"]
 }

 variable "sg_tags" {
    default = {
    Name = "allow-all-roboshop"
 }
 }

 variable "instances" {
  #   default = {
  #  mongodb = "t3.micro"
  #  redis = "t3.micro"
  #  mysql = "t3.micro"
  #  rabbitmq = "t3.micro"

  #   }
    default = ["mongodb", "redis", "mysql", "rabbitmq"]
 }
  
   variable "environment" {
    default = "dev"
   
 }