variable "instances" {
    default = ["mongo","mysql","redis","rabbitmq"]
    # default = {
    #     "mongo" = "t3.micro"
    #     "mysql" = "t3.small"
    #     "redis" = "t3.micro"
    #     "rabbitmq" = "t3.micro"
    # }

}

variable "zone_id" {
    default = "Z1003128U2OCSI7JICC9"
  
}

variable "domain_name" {
    default = "srin.store"
}