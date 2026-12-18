variable "bucket_name" {
  type        = string
  description = "Globally unique name of the bucket"
}

variable "environment" {
  type        = string
  description = "dev, test or prod"
  default     = "dev"

  validation {
    condition     = contains(["dev", "test", "prod"], var.environment)
    error_message = "Environment must be dev, test or prod."
  }
}

variable "zone" {
  type        = string
  description = "Data zone: raw, clean or final"
}