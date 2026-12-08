modules/ec2/

├── main.tf
├── variables.tf
├── outputs.tf
└── NOTES.md


1. AMI & Region alignment: data.aws_ami.al2023 must be declared in the same root module (or passed from a data source using the same AWS provider region where "demo1-key" exists).

2. Provider & key-pair locality: Ensure key_name values (such as "demo1-key") and subnet_id / vpc_security_group_ids belong to the exact same AWS region and VPC where aws_instance.this is provisioned.Have these values handly - (instance_type, volume_type, volume_size, iops   key_name  environment owner )

3. Tags: Name, Environment, and Owner are applied to every instance via each.key and each.value, making cost allocation, incident routing, and ownership queries straightforward in AWS Cost Explorer and Resource Groups. 
4. How to excute the script
   **Prerequisites** :
             a. Install Terraform and the AWS CLI.
             b. Authenticate your AWS session in ap-south-1 (for example via aws configure)
             c. Create (Bootstrap Terraform snippet or manually ) my-terraform-state-bucket-aka123 "S3" bucket in ap-south-1 with versioning, encryption, and public access blocks enabled   
   Execute the following:
   terraform init
   terraform validate
   terraform plan
   # if the terraform plan looks good , proceed for apply
   terraform apply --auto-approve=true
       
