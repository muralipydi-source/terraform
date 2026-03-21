data "aws_ami" "joindevops" {
    owners           = ["973714476881"]
    most_recent      = true
    filter {
    name   = "name"
    values = ["RHEL-9-DevOps-Practice"]
  }
  #name = "RHEL-9-DevOps-Practice"
  filter {
    name   = "root-device-type"
    values = ["ebs"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}
output "ami_id"   {
    value = data.aws_ami.joindevops
}



# data "aws_ami" "example" {
#   executable_users = ["self"]
#   most_recent      = true
#   name_regex       = "^myami-[0-9]{3}"
#   owners           = ["self"]

#   filter {
#     name   = "name"
#     values = ["myami-*"]
#   }

#   filter {
#     name   = "root-device-type"
#     values = ["ebs"]
#   }

#   filter {
#     name   = "virtualization-type"
#     values = ["hvm"]
#   }
# }