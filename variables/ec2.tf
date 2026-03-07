resource "aws_instance" "terraform" {
  ami           = var.ami_id
  instance_type = var.instance_type
  vpc_security_group_ids = [aws_security_group.allow_all.id]
  tags = var.ec2_tags
  region = var.region
}

resource "aws_security_group" "allow_all" {
  name        = var.sg_name
  description = "Security group for allowing all traffic"
  region = var.region

  egress {
    from_port   = var.egress_from_port # 0 means all ports
    to_port     = var.egress_to_port
    protocol    = var.protocol # -1 means all protocols
    cidr_blocks = var.cidr   # allows traffic from all IP addresses (0.0.0.0/0)
  }

  ingress {       
    from_port   = var.ingress_from_port
    to_port     = var.ingress_to_port
    protocol    = var.protocol
    cidr_blocks = var.cidr  
  }  

  tags = {
    name = "allow_all"
    terraform = "true"
  }
}