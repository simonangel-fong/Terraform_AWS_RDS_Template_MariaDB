variable "aws_region" {
  type        = string
  description = "aws region"
}

variable "aws_rds_pwd" {
  type        = string
  description = "aws rds password"
}

variable "aws_ami_ubuntu" {
  type        = string
  description = "AMI id of Ubuntu"
}

variable "aws_instance_key" {
  type        = string
  description = "AWS EC2 access key name"
}
