output "instance_id" {
  description = "ID of the EC2 instance."
  value       = aws_instance.host_server.id
}

output "public_ip" {
  description = "Public IPv4 address, if assigned."
  value       = aws_instance.host_server.public_ip
}

output "public_dns" {
  description = "Public DNS name, if assigned."
  value       = aws_instance.host_server.public_dns
}
