## Module highlights resuable variables
module "ec2" {
  source   = "./module/ec2"
  key_name = "[your_key_pair_name]"
}
