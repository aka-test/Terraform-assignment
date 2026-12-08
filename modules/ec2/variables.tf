variable "instances" {
  description = "Map of 5 EC2 instance configurations keyed by logical instance name."
  type = map(object({
    ami_id           = string
    instance_type    = string
    volume_type      = string
    volume_size      = number
    iops             = optional(number)
    key_name         = string
    environment      = string
    owner            = string
    subnet_id        = optional(string)
    vpc_security_group_ids = optional(list(string), [])
  }))

  validation {
    condition     = length(var.instances) == 5
    error_message = "The instances variable must define exactly 5 EC2 instances."
  }

  validation {
    condition = anytrue([
      for cfg in values(var.instances) : contains(["io1", "io2"], cfg.volume_type)
    ])
    error_message = "At least one EC2 instance must use an io1 or io2 root volume type."
  }
}
