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

