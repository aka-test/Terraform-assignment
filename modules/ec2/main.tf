resource "aws_instance" "ec2" {
  for_each = var.instances

  ami                    = each.value.ami_id
  instance_type          = each.value.instance_type
  key_name               = each.value.key_name
  subnet_id              = each.value.subnet_id
  vpc_security_group_ids = length(each.value.vpc_security_group_ids) > 0 ? each.value.vpc_security_group_ids : null

  root_block_device {
    volume_type = each.value.volume_type
    volume_size = each.value.volume_size
    # Required by AWS when volume_type is io1 or io2
    iops        = contains(["io1", "io2"], each.value.volume_type) ? each.value.iops : null
    encrypted   = true
  }

  tags = {
    Name        = each.key
    Environment = each.value.environment
  }

  lifecycle {
    prevent_destroy = true
  }
}
