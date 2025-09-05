provider "aws" {
  region = "ap-south-1"
}

resource "aws_instance" "this" {
  ami                         = "ami-02d26659fd82cf299"
  instance_type               = "t3.micro"
  key_name                    = "vscode"
  subnet_id                   = "subnet-002c13c295e15b962"
  vpc_security_group_ids      = ["sg-0faf822d53a668e97"]

  tags = {
    Name = "Terraform-pro"
  }

  root_block_device {
    volume_size = 8
    volume_type = "gp3"
    delete_on_termination = true
  }
}
