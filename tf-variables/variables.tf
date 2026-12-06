variable "aws_instance_type" {
  description = "What type of instance you want to create"
  type        = string
  validation {
    condition     = contains(["t3.small", "t3.micro"], var.aws_instance_type)
    error_message = "Invalid instance type. Allowed values are: t3.small, t3.micro."
  }
}

variable "ec2_config" {
  description = "EC2 instance configuration"
  type = object({
    v_type = string
    v_size = number
  })
  default = {
    v_type = "gp3"
    v_size = 8
  }
}
