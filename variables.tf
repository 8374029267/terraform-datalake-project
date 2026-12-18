variable "project_name" {
  type        = string
  description = "Prefix for all bucket names, lowercase letters, numbers and dashes"
  default     = "yourname-datalake"
}

variable "environment" {
  type        = string
  description = "dev, test or prod"
  default     = "dev"
}