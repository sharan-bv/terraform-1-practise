resource "aws_s3_bucket" "my_bucket" {
  bucket = var.bucket_name
}

resource "aws_instance" "first_terraform_instance" {
  ami           = var.ami_id
  instance_type = var.instance_type

  root_block_device {
    volume_size = var.volume_size
    volume_type = var.volume_type
  }
  tags = {
    Name = "Terraform-Ec2-hyd"
  }
}
