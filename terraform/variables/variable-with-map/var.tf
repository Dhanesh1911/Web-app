variable "vpc_cidrs" {
  type        = map(string)
  description = "CIDR block for each environment"
  default = {
    dev  = "10.70.0.0/16"
    test = "10.71.0.0/16"
    prod = "10.72.0.0/16"
  }
}

variable "instance_types" {
  type        = map(string)
  description = "Instance type for each environment"
  default = {
    dev  = "t3.micro"
    test = "t3.small"
    prod = "t3.medium"
  }
}