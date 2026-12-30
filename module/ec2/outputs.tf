output "instance_id" {
  description = "ID of the EC2 instance."
  value       = aws_instance.host_server.id
}

output "private_ip" {
  description = "Private IPv4 address of the EC2 instance."
  value       = aws_instance.host_server.private_ip
}

output "public_ip" {
  description = "Public IPv4 address, if assigned."
  value       = aws_instance.host_server.public_ip
}

output "public_dns" {
  description = "Public DNS name, if assigned."
  value       = aws_instance.host_server.public_dns
}
