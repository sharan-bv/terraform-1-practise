variable "aws_region" {
  type        = string
  description = "The AWS region to deploy into"
}

variable "ami_id" {
  type        = string
  description = "The OS image ID for the EC2 instance"
}

variable "instance_type" {
  type        = string
  description = "The size of the EC2 instance"
}

variable "volume_size" {
  type        = number
  description = "The size of the EBS root volume"
}

variable "volume_type" {
  type        = string
  description = "The type of the EBS root volume"
}

variable "bucket_name" {
  type        = string
  description = "The globally unique-name for the S3 bucket"
}