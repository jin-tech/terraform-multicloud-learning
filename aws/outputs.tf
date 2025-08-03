# Output values that will be displayed after terraform apply
# These provide important information about the created resources

output "vpc_id" {
  description = "ID of the VPC"
  value       = aws_vpc.main.id
}

output "vpc_cidr_block" {
  description = "CIDR block of the VPC"
  value       = aws_vpc.main.cidr_block
}

output "public_subnet_id" {
  description = "ID of the public subnet"
  value       = aws_subnet.public.id
}

output "internet_gateway_id" {
  description = "ID of the Internet Gateway"
  value       = aws_internet_gateway.main.id
}

output "security_group_id" {
  description = "ID of the security group"
  value       = aws_security_group.web_server.id
}

output "ec2_instance_id" {
  description = "ID of the EC2 instance"
  value       = aws_instance.web_server.id
}

output "ec2_instance_public_ip" {
  description = "Public IP address of the EC2 instance"
  value       = aws_instance.web_server.public_ip
}

output "ec2_instance_public_dns" {
  description = "Public DNS name of the EC2 instance"
  value       = aws_instance.web_server.public_dns
}

output "web_server_url" {
  description = "URL to access the web server"
  value       = "http://${aws_instance.web_server.public_ip}"
}

output "s3_bucket_name" {
  description = "Name of the S3 bucket"
  value       = aws_s3_bucket.static_files.bucket
}

output "s3_bucket_arn" {
  description = "ARN of the S3 bucket"
  value       = aws_s3_bucket.static_files.arn
}

output "availability_zones" {
  description = "List of availability zones used"
  value       = data.aws_availability_zones.available.names
}

output "ami_id" {
  description = "ID of the AMI used for the EC2 instance"
  value       = data.aws_ami.amazon_linux.id
}

# Sensitive outputs (not displayed in logs)
output "instance_private_ip" {
  description = "Private IP address of the EC2 instance"
  value       = aws_instance.web_server.private_ip
  sensitive   = false  # Set to true if you want to hide this in logs
}

# Complex output showing resource relationships
output "infrastructure_summary" {
  description = "Summary of the created infrastructure"
  value = {
    vpc = {
      id   = aws_vpc.main.id
      cidr = aws_vpc.main.cidr_block
    }
    subnet = {
      id                = aws_subnet.public.id
      cidr              = aws_subnet.public.cidr_block
      availability_zone = aws_subnet.public.availability_zone
    }
    instance = {
      id          = aws_instance.web_server.id
      type        = aws_instance.web_server.instance_type
      public_ip   = aws_instance.web_server.public_ip
      private_ip  = aws_instance.web_server.private_ip
    }
    storage = {
      bucket_name = aws_s3_bucket.static_files.bucket
      bucket_arn  = aws_s3_bucket.static_files.arn
    }
  }
}
