module "vpc" { 
source = "./module/vpc" 
vpc_cidr = "10.0.0.0/16" 
public_subnet_cidr = "10.0.0.0/24" 
private_subnet_cidr = "10.0.1.0/24" 
sg_name = "my-security-group-vpc" 
public_az = "ap-south-1a" 
private_az = "ap-south-1b"  
}

module "ec2" { 
source = "./module/ec2" 
ami    = "ami-07a00cf47dbbc844c" 
instance_type = "t3.micro" 
key_name = "ubuntu" 
public_subnet = module.vpc.public_subnet_id 
private_subnet = module.vpc.private_subnet_id 
sg_id = module.vpc.sg_id 
}


