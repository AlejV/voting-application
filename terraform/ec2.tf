# Find the latest official Ubuntu 24.04 AMD64 AMI
data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"]

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

# Instance A - Frontend and Bastion
resource "aws_instance" "frontend" {
  ami                    = data.aws_ami.ubuntu.id
  instance_type          = "t3.micro"
  subnet_id              = aws_subnet.public.id
  vpc_security_group_ids = [aws_security_group.frontend.id]
  key_name               = "alex-key-pair"

  associate_public_ip_address = true

  tags = {
    Name = "voting-frontend"
  }
}

# Instance B - Redis and Worker
resource "aws_instance" "backend" {
  ami                    = data.aws_ami.ubuntu.id
  instance_type          = "t3.micro"
  subnet_id              = aws_subnet.private.id
  vpc_security_group_ids = [aws_security_group.backend.id]
  key_name               = "alex-key-pair"

  associate_public_ip_address = false

  tags = {
    Name = "voting-backend"
  }
}

# Instance C - PostgreSQL
resource "aws_instance" "database" {
  ami                    = data.aws_ami.ubuntu.id
  instance_type          = "t3.micro"
  subnet_id              = aws_subnet.private.id
  vpc_security_group_ids = [aws_security_group.database.id]
  key_name               = "alex-key-pair"

  associate_public_ip_address = false

  tags = {
    Name = "voting-database"
  }
}