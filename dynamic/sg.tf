resource "aws_security_group" "roboshop_instance" {
  name        = "roboshop-strict-sg"
  description = "strict-security"

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]     
  }

    # block 
 dynamic "ingress" {
    for_each = toset(var.ingre_ports)
    content {
        from_port = ingress.value
        to_port     = ingress.value
        protocol    = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }
  }  


  tags = {
    Name = "roboshop-strict-sg"
    terraform = "true"
 }
}