resource "aws_instance" "terraform" {
#   for_each = var.instances
    for_each = toset(var.instances)
  ami           = "ami-0220d79f3f480ecf5"
 # instance_type = each.value
    instance_type = "t3.micro"
  vpc_security_group_ids = [aws_security_group.allow_all.id]

  tags = {
    #name = each.key
    Name = each.value
    terraform = "true"
  }
}
# resource "aws_instance" "terraform" {
#   count = 4
resource "aws_security_group" "allow_all" {
  name        = "allow_all"
  description = "Security group for allowing all traffic"

  egress {
    from_port   = 0 # Allow all outbound traffic
    to_port     = 0
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]   # Allow traffic to all IP addresses 
  }

  ingress {       
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]  
  }  

  tags = {
    Name = "allow_all"
    terraform = "true"
 }
}