# output "default_output" {
#   value = module.vpc-mod.default_output
# }

output "my_vpc_id"{
   value = module.vpc-mod.my_vpc_id
}
output "public_subnet_ids"{
  value = module.vpc-mod.public_subnet_ids
}


# output "private_subnet_ids"{
#   value = module.vpc-mod.private_subnet_ids
# }


# output "database_subnet_ids"{
#   value = module.vpc-mod.database_subnet_ids
# }