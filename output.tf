output "vpc_id" {
  value       = aws_vpc.main.id
  description = "ID of the VPC"
}

# Subnet outputs (kept flexible in case your config uses either public or public1)
output "public_subnet_id" {
  value       = try(aws_subnet.public.id, null)
  description = "ID of the public subnet (aws_subnet.public) if present"
}

output "public1_subnet_id" {
  value       = try(aws_subnet.public1.id, null)
  description = "ID of the public subnet (aws_subnet.public1) if present"
}

output "security_group_id" {
  value       = aws_security_group.ec2_sg.id
  description = "ID of the EC2 security group"
}

# ----------------------------
# EC2 Private IP outputs
# ----------------------------

output "ansible_controller_private_ip" {
  description = "Private IP of the ansible-controller instance"
  value       = aws_instance.ansible-controller.private_ip
}

output "nginx_private_ips" {
  description = "Private IPs of the nginx instances (count-based)"
  value       = aws_instance.my-ec2-nginx[*].private_ip
}

output "jenkins_private_ips" {
  description = "Private IPs of the jenkins instances (count-based)"
  value       = aws_instance.my-ec2-jenkins[*].private_ip
}

# Handy combined view
output "ec2_private_ips" {
  description = "All EC2 private IPs grouped by role"
  value = {
    ansible_controller = aws_instance.ansible-controller.private_ip
    nginx              = aws_instance.my-ec2-nginx[*].private_ip
    jenkins            = aws_instance.my-ec2-jenkins[*].private_ip
  }
}
