terraform {
  required_version = ">= 1.11.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }

  backend "s3" {
    bucket       = "my-terraform-state-bucket-aka123"
    key          = "demo/ec2/terraform.tfstate"
    region       = "ap-south-1"
    encrypt      = true
    use_lockfile = true
  }
}

provider "aws" {
  region = "ap-south-1"
}

data "aws_ami" "al2023" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-*-x86_64"]
  }
}

module "ec2" {
  source = "./modules/ec2"

  instances = {
    "web-app-01" = {
      ami_id        = data.aws_ami.al2023.id
      instance_type = "t3.medium"
      volume_type   = "io2"
      volume_size   = 100
      iops          = 3000
      key_name      = "db-primary-key"
      environment   = "demo"
      owner         = "team-aka"
    }
    "web-app-01" = {
      ami_id        = data.aws_ami.al2023.id
      instance_type = "t3.medium"
      volume_type   = "gp3"
      volume_size   = 40
      key_name      = "web-app-key"
      environment   = "demo"
      owner         = "team-aka"
    }
    "worker-queue-01" = {
      ami_id        = data.aws_ami.al2023.id
      instance_type = "c7i.large"
      volume_type   = "gp3"
      volume_size   = 60
      key_name      = "worker-key"
      environment   = "demo"
      owner         = "team-aka"
    }
    "analytics-batch-01" = {
      ami_id        = data.aws_ami.al2023.id
      instance_type = "r7i.large"
      volume_type   = "io1"
      volume_size   = 80
      iops          = 2000
      key_name      = "analytics-key"
      environment   = "demo"
      owner         = "team-aka"
    }
    "bastion-jump-01" = {
      ami_id        = data.aws_ami.al2023.id
      instance_type = "t3.micro"
      volume_type   = "gp2"
      volume_size   = 20
      key_name      = "bastion-key"
      environment   = "demo"
      owner         = "team-aka"
    }
  }
}

output "ec2_instance_ids" {
  value = module.ec2.instance_ids
}

output "ec2_private_ips" {
  value = module.ec2.private_ips
}
