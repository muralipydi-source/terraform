resource "aws_instance" "example" {
  count = length(var.instances)
  ami           = "ami-09c813fb71547fc4f"
  instance_type = lookup(var.instance_type, terraform.workspace)
  vpc_security_group_ids = [ aws_security_group.allow-all.id ]
    #vpc_security_group_ids = local.sg_id
  tags = merge(
    var.common_tags,
  
  {
    Name = "${var.Project}-${var.instances[count.index]}-${terraform.workspace}"
    Component = var.instances[count.index]
    Environment = terraform.workspace
  }
  )
}


resource "aws_security_group" "allow-all" {
  # ... other configuration ...
  name = "${var.Project}-${var.sg_name}-${terraform.workspace}" #allow-all-dev
  description = var.sg_description

      ingress {
    from_port       = 0
    to_port         = 0
    protocol        = "-1"
    cidr_blocks      = ["0.0.0.0/0"]
    ipv6_cidr_blocks = ["::/0"]
  }
      egress {
    from_port       = 0
    to_port         = 0
    protocol        = "-1"
    cidr_blocks      = ["0.0.0.0/0"]
    ipv6_cidr_blocks = ["::/0"]
  }

  tags = merge(
    var.common_tags,
    {
      Name = "${var.Project}-${var.sg_name}-${terraform.workspace}"
    }
  )
}

