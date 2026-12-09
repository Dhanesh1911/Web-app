variable "vpc_count" {
  type        = number
  description = "Number of VPCs to create"
  default     = 2
}

variable "env_name" {
  type        = string
  description = "Environment name used in tags"
  default     = "default-env"
}