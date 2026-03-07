data "aws_ami" "joindevops" {
    owners = ["973714476881"] # Red Hat's AWS account ID
    most_recent = true

    filter {
        name = "name"
        values = ["Redhat-9-DevOps-Practice*"]
    }


    filter {
        name = "root-device-type"
        values = ["ebs"]
    }

    filter {
      name = "virtualization-type"
      values = ["hvm"]
    }
}

output "ami_id" {
    value = data.aws_ami.joindevops.id
  
}

data "aws_instance" "mongodb" {
    instance_id = "i-00787f81a1b91bbaf"
}

output "mongodb_private_ip" {
    value = data.aws_instance.mongodb.private_ip
}