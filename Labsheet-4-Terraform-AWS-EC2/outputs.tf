output "instance_id" {
  description = "ID of the EC2 instance created by Terraform."
  value       = aws_instance.my_server.id
}

output "ami_id" {
  description = "Amazon Linux 2023 AMI selected in ap-south-1."
  value       = data.aws_ami.amazon_linux.id
}

output "availability_zone" {
  description = "Availability zone where the EC2 instance was launched."
  value       = aws_instance.my_server.availability_zone
}
