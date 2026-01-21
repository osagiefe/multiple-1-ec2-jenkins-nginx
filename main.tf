locals {
  nginx_count   = 5
  jenkins_count = 5
}

resource "aws_instance" "ansible-controller" {

  ami                         = var.ami
  instance_type               = var.instance_type
  key_name                    = "jenkins"
  subnet_id                   = aws_subnet.public1.id
  vpc_security_group_ids      = [aws_security_group" "ec2_sg.id]
  availability_zone           = var.avail_zone
  associate_public_ip_address = true
  user_data                   = file("ansible.sh")
  tags = {
    Name = "${var.env_prefix}-ansible-controller"
  }
}

resource "aws_instance" "my-ec2-nginx" {
  ami           = var.ami
  instance_type = var.instance_type
  count         = local.nginx_count

  subnet_id                   = aws_subnet.public.id
  vpc_security_group_ids      = [aws_security_group.ec2_sg.id]
  associate_public_ip_address = true

  user_data = file("nginx.sh")
  key_name  = "jenkins"

  tags = {
    Name = "${var.env_prefix}-nginx-${count.index + 1}"
  }
}

resource "aws_instance" "my-ec2-jenkins" {
  ami           = var.ami
  instance_type = var.instance_type
  count         = local.jenkins_count

  subnet_id                   = aws_subnet.public.id
  vpc_security_group_ids      = [aws_security_group.ec2_sg.id]
  associate_public_ip_address = true

  user_data = file("jenkins.sh")
  key_name  = "jenkins"

  tags = {
    Name = "${var.env_prefix}-jenkins-${count.index + 1}"
  }
}
