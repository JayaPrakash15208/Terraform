variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}

variable "key_name" {
  description = "EC2 key pair"
  type        = string
}

variable "servers" {
  description = "Server configuration"
  type = map(object({
    instance_type = string
  }))
}
