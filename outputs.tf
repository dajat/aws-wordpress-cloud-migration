output "instance_id" {
  description = "ID of the EC2 instance hosting WordPress."
  value       = module.ec2.instance_id
}

output "private_ip" {
  description = "Private IPv4 address used by the Ansible inventory."
  value       = module.ec2.private_ip
}

output "public_ip" {
  description = "Public IPv4 address, when a public address is assigned."
  value       = module.ec2.public_ip
}

output "public_dns" {
  description = "Public DNS name, when a public address is assigned."
  value       = module.ec2.public_dns
}
