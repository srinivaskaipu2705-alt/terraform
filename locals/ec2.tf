resource "aws_instance" "terraform" {
  ami           = local.ami_id
  instance_type = local.instance_type
  vpc_security_group_ids = [aws_security_group.allow_all.id]

  tags = local.ec2_tags
}


resource "aws_security_group" "allow_all" {
  name        = "${local.common_name}-allow-all"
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

  tags = merge(
    var.common_tags,
    {
      Name = "${local.common_name}-allow-all"
    }
  )
}