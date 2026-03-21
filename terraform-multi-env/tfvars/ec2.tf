resource "aws_instance" "example" {
  count = length(var.instances)
  ami           = "ami-09c813fb71547fc4f"
  instance_type = "t3.micro"
  vpc_security_group_ids = [ aws_security_group.allow-all.id ]
    #vpc_security_group_ids = local.sg_id
  tags = merge(
    var.common_tags,
  
  {
    Name = "${var.Project}-${var.instances[count.index]}-${var.environment}"
    Component = var.instances[count.index]
    Environment = var.environment
  }
  )
}


resource "aws_security_group" "allow-all" {
  # ... other configuration ...
  name = "${var.Project}-${var.sg_name}-${var.environment}" #allow-all-dev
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
      Name = "${var.Project}-${var.sg_name}-${var.environment}"
    }
  )
}

