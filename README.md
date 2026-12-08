modules/ec2/
├── main.tf
├── variables.tf
├── outputs.tf
└── NOTES.md

Provider & key-pair locality: Ensure key_name values (such as "demo1-key") and subnet_id / vpc_security_group_ids belong to the exact same AWS region and VPC where aws_instance.this is provisioned.

Tags: Name, Environment, and Owner are applied to every instance via each.key and each.value, making cost allocation, incident routing, and ownership queries straightforward in AWS Cost Explorer and Resource Groups. 
