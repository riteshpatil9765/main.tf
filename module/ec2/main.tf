resource "aws_instance" "public_instance" { 
  ami = var.ami 
  instance_type = var.instance_type 
  key_name = var.key_name 
  subnet_id = var.public_subnet 
  vpc_security_group_ids = [var.sg_id] 
  associate_public_ip_address = true 
  user_data = file("/root/terraform-b30/module/ec2/user-data.sh") 
  tags = { 
    Name = "public-instance" 
  } 
} 


resource "aws_instance" "private_instance" { 
  ami = var.ami  
  instance_type = var.instance_type 
  key_name = var.key_name 
  subnet_id = var.private_subnet 
  vpc_security_group_ids = [var.sg_id] 
  user_data = file("/root/terraform-b30/module/ec2/user-data.sh") 
  tags = {
    Name = "private-instance" 
} 
}