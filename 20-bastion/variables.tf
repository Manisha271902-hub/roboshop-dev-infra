variable "project_name" {
  default = "roboshop"
}

variable "environment" {
  default = "dev"
}

variable "sg_names"{
    type = list
    default = [
      #databases
      "mongodb", "redis", "mysql", "dynamodb",
      #backend
      "catalogue", "user", "cart", "shipping", "payment",
      #frontend
      "frontend",
      #bastion
      "bastion"
      ]
}


# variable "sg_tags"{
#   type=map
#   default = {}

# }

# variable "sg_description" {
#   type = string
# }

