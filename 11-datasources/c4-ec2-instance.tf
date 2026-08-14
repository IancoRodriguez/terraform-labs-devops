resource "aws_instance" "my-ec2-vm" {
  ami                    = data.aws_ami.amzlinux.id
  instance_type          = "t3.micro"
  vpc_security_group_ids = [aws_security_group.vpc-ssh.id, aws_security_group.vpc-web.id]
  user_data              = <<-USERDATA
    #!/bin/bash
    dnf update -y
    dnf install httpd -y
    systemctl enable httpd
    systemctl start httpd
    echo "<h1>Welcome to Practico Terraform de Federico ! AWS Infra created using Terraform in us-east-1 Region</h1>" > /var/www/html/index.html
    USERDATA
  tags = {
    "Name" = "myec2vm"
  }
}
