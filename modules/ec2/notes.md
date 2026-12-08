# EC2 Module Notes

## Protected Instance & Rationale

- **Assumtion that we have all the associated ami's, VPC,Subnet, modification should made to the variables files**
-

## Terraform `lifecycle` Behavior Note

In Terraform HCL, `prevent_destroy` only accepts a static boolean literal (`true` or `false`) and cannot be evaluated dynamically per 
`each.key` inside a single `for_each` resource block. Setting `prevent_destroy = true` on `aws_instance.this` blocks 
Terraform from destroying any instance managed by that resource block during `terraform plan` or `terraform destroy`.

