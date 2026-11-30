variable "service_name" {
  description = "DNS label for the synthetic service."
  type        = string
  default     = "example-api"

  validation {
    condition     = can(regex("^[a-z]([a-z0-9-]{0,30}[a-z0-9])?$", var.service_name))
    error_message = "Use a lowercase DNS label between 1 and 32 characters."
  }
}

variable "port" {
  description = "Port documented in the local manifest."
  type        = number
  default     = 8080

  validation {
    condition     = floor(var.port) == var.port && var.port >= 1024 && var.port <= 65535
    error_message = "Use an integer between 1024 and 65535."
  }
}
