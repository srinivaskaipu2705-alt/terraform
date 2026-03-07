resource "aws_route53_record" "roboshop" {
    count = 4
  zone_id = var.zone_id
  name    ="${aws_instance.terraform[count.index].id}.${var.domain_name}"
  type    = "A"
  ttl     = 1
  records = [aws_instance.terraform[count.index].private_ip]
  allow_overwrite = true
}