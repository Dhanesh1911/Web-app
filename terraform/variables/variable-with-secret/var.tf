variable "db_password" {
  type        = string
  description = "Database password (secret)"
  sensitive   = true
}

variable "bucket_name" {
  type        = string
  description = "S3 bucket name"
  default     = "my-learn-secret-8472"
}