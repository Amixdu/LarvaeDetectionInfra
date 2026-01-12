variable "bucket_name" {
  default     = "larvae-media-dev"
  description = "S3 bucket name for dev environment"
}

variable "aws_access_key" {
  type      = string
  sensitive = true
}

variable "aws_secret_key" {
  type      = string
  sensitive = true
}

variable "aws_region" {
  default = "us-east-1"
}