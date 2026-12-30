module "ec2" {
  source = "./module/ec2"

  key_name                    = var.key_name
  subnet_id                   = var.subnet_id
  vpc_security_group_ids      = var.vpc_security_group_ids
  instance_type               = var.instance_type
  associate_public_ip_address = var.associate_public_ip_address
}
