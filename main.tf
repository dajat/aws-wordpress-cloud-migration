## Module highlights resuable variables
module "ec2" {
  source   = "./module/ec2"
  key_name = "my-key-pair"
}