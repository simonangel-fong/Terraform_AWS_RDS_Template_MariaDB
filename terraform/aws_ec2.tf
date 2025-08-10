# ##############################
# Bastion SG
# ##############################
resource "aws_security_group" "bastion_sg" {
  name = "bastion_sg"

  vpc_id = aws_vpc.vpc_main.id

  # allow incoming ssh
  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # allow outbound any
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "bastion_sg"
  }
}

# ##############################
# Bastion instance
# ##############################
resource "aws_instance" "bastion_instance" {
  instance_type               = "t2.micro"
  ami                         = var.aws_ami_ubuntu
  subnet_id                   = aws_subnet.main_subnet_public.id
  associate_public_ip_address = true # allow public ip
  security_groups             = [aws_security_group.bastion_sg.id]
  key_name                    = var.aws_instance_key
  user_data                   = file("${path.module}/../ec2/user_data.sh")

  tags = {
    Name = "bastion_instance"
  }
}

# ##############################
# RDS Output
# ##############################
output "aws_instance_ssh" {
  value = "ssh -i terraform-ec2.pem ubuntu@${aws_instance.bastion_instance.public_ip}"
}
