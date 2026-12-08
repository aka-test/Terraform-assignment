output "instance_ids" {
  description = "EC2 instance ID."
  value = {
    for name, inst in aws_instance.this : name => inst.id
  }
}

output "private_ips" {
  description = "EC2 private IP address."
  value = {
    for name, inst in aws_instance.this : name => inst.private_ip
  }
}
