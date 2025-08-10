
# ##############################
# Subnet group
# ##############################
resource "aws_db_subnet_group" "mariadb_subnet" {
  name = "mariadb_subnet"
  subnet_ids = [
    aws_subnet.main_subnet_private_1.id,
    aws_subnet.main_subnet_private_2.id
  ]

  tags = {
    Name = "mariadb_subnet"
  }
}

# ##############################
# Parameter group
# ##############################
resource "aws_db_parameter_group" "mariadb_parameters" {
  name   = "mariadb-parameters"
  family = "mariadb10.5" # correspond with the engine version of the RDS instance

  parameter {
    name  = "max_allowed_packet"
    value = "16777216"
  }

  tags = {
    Name = "mariadb_parameters"
  }
}

# ##############################
# vpc sg
# ##############################
resource "aws_security_group" "mariadb-sg" {
  name   = "mariadb-sg"
  vpc_id = aws_vpc.vpc_main.id

  # allow incoming traffic: only from bastion host
  ingress {
    from_port       = 3306
    to_port         = 3306
    protocol        = "tcp"
    security_groups = [aws_security_group.bastion_sg.id] # refer bastion host sg
  }

  # allow outbound traffic: any
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
    self        = true # Add itself as a source to this ingress rule.
  }
}

# ##############################
# RDS instance
# ##############################
resource "aws_db_instance" "mariadb_instance" {
  db_name    = "mariadb"
  identifier = "mariadb" # The name of the RDS instance

  engine            = "mariadb"
  engine_version    = "10.5.25"
  instance_class    = "db.t3.micro" # free tier
  allocated_storage = 10
  storage_type      = "gp2"

  username = "root"
  password = var.aws_rds_pwd

  db_subnet_group_name   = aws_db_subnet_group.mariadb_subnet.name
  parameter_group_name   = aws_db_parameter_group.mariadb_parameters.name
  vpc_security_group_ids = [aws_security_group.mariadb-sg.id]

  # single az
  multi_az          = false
  availability_zone = aws_subnet.main_subnet_private_1.availability_zone

  # # high availability
  # multi_az = true

  skip_final_snapshot = true

  tags = {
    Name = "mariadb_instance"
  }
}

# ##############################
# RDS Output
# ##############################
output "aws_rds_address" {
  value = aws_db_instance.mariadb_instance.address
}

