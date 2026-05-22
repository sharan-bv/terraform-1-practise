output "public_ip" {
  value       = aws_instance.first_terraform_instance.public_ip
  description = "The public IP address of our EC2 instance"
}

output "bucket_name_output" {
  value       = aws_s3_bucket.my_bucket.bucket
  description = "The exact name of our deployed S3 bucket"
}