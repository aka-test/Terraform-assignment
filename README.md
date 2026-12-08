modules/ec2/
├── main.tf
├── variables.tf
├── outputs.tf
└── NOTES.md

AMI & Region alignment: data.aws_ami.al2023 must be declared in the same root module (or passed from a data source using the same AWS provider region where "demo1-key" exists).

Provider & key-pair locality: Ensure key_name values (such as "demo1-key") and subnet_id / vpc_security_group_ids belong to the exact same AWS region and VPC where aws_instance.this is provisioned.

Tags: Name, Environment, and Owner are applied to every instance via each.key and each.value, making cost allocation, incident routing, and ownership queries straightforward in AWS Cost Explorer and Resource Groups. 
