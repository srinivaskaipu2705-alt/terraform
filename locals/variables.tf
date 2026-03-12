variable "project" {
  default = "roboshop"
}
  
variable "environment" {
  default = "dev"
}
# variables won't refer one variavle to another variable, if we want to refer then we can use locals
# variable "common_name" {
#   default = "${var.project}- ${var.environment}"
  
# }

variable "ami_id" {
    type       = string  
    default     = "ami-0220d79f3f480ecf5"
}

variable "instance_type" {
  type       = string
  default     = "t3.micro"
}

variable "common_tags" {
  type     = map(string)
  default     = {
    terraform = "true"
    project   = "roboshop"
    environment = "dev"
  } 
}

variable "region" {
  type       = string
  default     = "us-east-1"
}

variable "sg_name" {
  type       = string
  default     = "allow_all"
  # optional to inform users what is this  variable about 
  description = "security group name to attach to ec2 instances"
}

variable "cidr" {
  type       = list
  default     = ["0.0.0.0/0"]
}

variable "ingress_from_port" {
  type = number
  default = 0
}

variable "ingress_to_port" {
  type = number
  default = 0
}

variable "egress_from_port" {
  type = number
  default = 0
}

variable "egress_to_port" {
  type = number
  default = 0
}

variable "protocol" {
  type = string
  default = "-1"
}

