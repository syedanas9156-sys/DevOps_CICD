variable "aws_region" {
  type    = string
  default = "ap-south-1"
}

variable "availability_zone" {
  type    = string
  default = "ap-south-1a"
}

variable "allowed_http_cidrs" {
  description = "CIDR ranges allowed to access HTTP; narrow this in production"
  type        = list(string)
  default     = ["0.0.0.0/0"]
}

variable "allowed_https_cidrs" {
  description = "CIDR ranges allowed to access HTTPS; narrow this in production"
  type        = list(string)
  default     = ["0.0.0.0/0"]
}
