
resource "aws_instance" "nginxserver" {
  ami                         = "ami-02f853b31ccb5871f"
  instance_type               = "t3.micro"
  vpc_security_group_ids      = [aws_security_group.nginx_sg.id]
  subnet_id                   = aws_subnet.public_subnet.id
  associate_public_ip_address = true
  user_data                   = <<-EOF
                                #!/bin/bash
                                sudo apt update -y
                                sudo apt install nginx -y
                                sudo systemctl start nginx
                                sudo systemctl enable nginx
                                EOF
  tags = {
    Name = "nginxserver"
  }
}
