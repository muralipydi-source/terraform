resource "aws_instance" "roboshop" {
  for_each      = toset(var.instances)
  ami           = var.ami_id
  instance_type = var.instance_type #each.value #var.environment == "dev" ? "t3.micro" : "t3.small"
  #instance_type = each.value
  vpc_security_group_ids = [aws_security_group.allow-all.id]
  tags = {
    Name = each.key
  }
}

resource "aws_security_group" "allow-all" {
  # ... other configuration ...
  # name        = var.sg_name
  # description = var.sg_description

  dynamic "ingress" {
    for_each = var.ingress_ports
    content {
      from_port        = ingress.value["from_port"] #var.from_port
      to_port          = ingress.value["to_port"]   #var.to_port
      protocol         = ingress.value["protocol"]
      cidr_blocks      = var.cidr_blocks
      ipv6_cidr_blocks = ["::/0"]
    }
  }
  egress {
    from_port        = var.from_port
    to_port          = var.to_port
    protocol         = 0
    cidr_blocks      = var.cidr_blocks
    ipv6_cidr_blocks = ["::/0"]
  }

  tags = var.sg_tags
}

