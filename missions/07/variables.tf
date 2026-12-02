variable "region" {
  description = "Commercial AWS region for this disposable lab"
  type        = string
  default     = "us-east-1"
}
variable "aws_profile" {
  description = "Named local AWS profile; no credentials belong in these files"
  type        = string
  default     = "asteria"
}
variable "name" {
  description = "Short unique resource prefix"
  type        = string
  default     = "asteria-m07"
  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{2,19}$", var.name))
    error_message = "Use 3–20 lowercase letters, digits or hyphens, starting with a letter."
  }
}
variable "instance_type" {
  description = "Compatible x86 learning instance; real AWS charges apply"
  type        = string
  default     = "t3.micro"
  validation {
    condition     = contains(["t3.micro", "t3.small"], var.instance_type)
    error_message = "This AL2023 x86 lab supports t3.micro or t3.small."
  }
}
