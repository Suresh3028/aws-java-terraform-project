resource "aws_instance" "app" {
  ami           = "ami-0ecb62995f68bb549" # Ubuntu 22.04 (ap-south-1)
  instance_type = "t2.micro"
  key_name      = var.key_name
  security_groups = [aws_security_group.web_sg.name]

  user_data = file("../scripts/install.sh")

  tags = {
    Name = "Java-Tomcat-Server"
  }
}




resource "aws_launch_template" "nginx" {
  image_id = "ami-0f58b397bc5c1f2e8"
  instance_type = "t2.micro"
  user_data = filebase64("../scripts/nginx.sh")
}

resource "aws_autoscaling_group" "nginx_asg" {
  desired_capacity = 2
  max_size = 4
  min_size = 1
  vpc_zone_identifier = aws_subnet.public[*].id
  launch_template {
    id = aws_launch_template.nginx.id
    version = "$Latest"
  }
}
