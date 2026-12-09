variable "azs" {
  type        = list(string)
  description = "List of availability zones"
  default     = ["us-east-1a", "us-east-1b", "us-east-1c"]
}

variable "cidrs" {
  type        = list(string)
  description = "List of CIDR blocks"
  default     = ["10.60.0.0/16", "10.61.0.0/16", "10.62.0.0/16"]
}