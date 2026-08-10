variable "project" {
  description = "Project name, used as a resource name prefix"
  type        = string
  default     = "sandbox"
}

variable "environment" {
  description = "Environment name"
  type        = string
  default     = "dev"
}

variable "region" {
  description = "AWS region to deploy into"
  type        = string
  default     = "us-east-1"
}

variable "availability_zones" {
  description = "Availability zones to spread public subnets across"
  type        = list(string)
  default     = ["us-east-1a", "us-east-1b"]
}
