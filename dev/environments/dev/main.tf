resource "aws_security_group" "web" {

  name        = "terraform-for-each-sg"
  description = "Security group for for_each module lab"

  vpc_id = data.aws_vpc.default.id

  ingress {
    description = "SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"

    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "HTTP"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"

    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port = 0
    to_port   = 0
    protocol  = "-1"

    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name      = "terraform-for-each-sg"
    ManagedBy = "Terraform"
  }
}

module "server" {

  source = "../../modules/ec2"

  for_each = var.servers

  name = "terraform-${each.key}"

  ami_id = data.aws_ami.amazon_linux.id

  instance_type = each.value.instance_type

  key_name = var.key_name

  security_group_id = aws_security_group.web.id
}
