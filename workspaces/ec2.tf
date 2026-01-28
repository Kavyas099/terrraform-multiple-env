resource "aws_instance" "kavya" {
  ami = ""
  vpc_security_group_ids = [aws_security_group.allow.id]
  instance_type = lookup(var.instance_type, terraform.workspace)

  tags = merge ( 
    var.common_tags,

    {
        Name = "var.project-${terraform.workspace}"
    }
  )
}

resource "aws_security_group" "allow" {
  name = "allow_tls-${terraform.workspace}"

  ingress {
    from_port = 22
    to_port = 22
    protocol = "TCP"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
from_port = 0
to_port = 0
protocol = "-1"
cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = var.project
  }
}