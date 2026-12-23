## Uses value from root main.tf

# Retrieve Ubuntu 24.04 LTS AMI
data "aws_ssm_parameter" "ubuntu" {
  name = "/aws/service/canonical/ubuntu/server/noble/stable/current/amd64/hvm/ebs-gp3/ami-id"
}

# Create EC2 host server
resource "aws_instance" "host_server" {
  ami                         = data.aws_ssm_parameter.ubuntu.value
  instance_type               = "t3.micro"
  subnet_id                   = "subnet-017b10b6a8991b3db"
  vpc_security_group_ids      = ["sg-0ee43b454b7b7d5c1"]
  key_name                    = var.key_name
  associate_public_ip_address = true

  metadata_options {
    http_tokens = "required"
  }

  root_block_device {
    volume_size = 20
    volume_type = "gp3"
    encrypted   = true
  }

  tags = {
    Name        = "Host-Server"
    Environment = "Development"
  }
}

