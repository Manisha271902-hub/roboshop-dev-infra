resource "aws_ssm_parameter" "vpc_id" {
  name = "/${var.project_name}/${var.environment}/vpc_id"
  type= "String"
  value = module.vpc-mod.my_vpc_id
}

resource "aws_ssm_parameter" "public_subnet_ids" {
  name = "/${var.project_name}/${var.environment}/public_subnet_ids"
  type= "StringList"
  value = join(",", module.vpc-mod.public_subnet_ids)
  
}

#Ipud , VPC crate ayaka parameter store lo id update aytadi
#subnet ids kuda parameter store lo update aytay


resource "aws_ssm_parameter" "private_subnet_ids" {
  name = "/${var.project_name}/${var.environment}/private_subnet_ids"
  type= "StringList"
  value = join(",", module.vpc-mod.private_subnet_ids)
  
}


resource "aws_ssm_parameter" "database_subnet_ids" {
  name = "/${var.project_name}/${var.environment}/database_subnet_ids"
  type= "StringList"
  value = join(",", module.vpc-mod.database_subnet_ids)
  
  
}
