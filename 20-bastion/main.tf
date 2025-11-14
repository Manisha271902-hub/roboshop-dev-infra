resource "aws_instance" "terraform" {
  ami           = local.ami_id
  instance_type = "t3.micro"
  vpc_security_group_ids = [local.bastion_sg_id]
  subnet_id = local.public_subnet_ids
  tags = {
    Name = "terraform"
    Terraform = true
  }
}
