locals {
  ami_id=data.aws_ami.terraform.id
  bastion_sg_id=data.aws_ssm_parameter.bastion_sg_id.value 
#   subnet_id = data.aws_ssm_parameter.subnet_ids.value 
  public_subnet_ids=split(",", data.aws_ssm_parameter.public_subnet_ids.value)[0]
  #above line lo value iyakunde , aws lo ee parameter ki una 9 attributes ostay, dhantlo value ante ee sg id ostadi
  #check in AWS console
}