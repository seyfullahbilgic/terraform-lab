variable "service_name" {
  description = "DNS label for the service."
  type        = string
}

variable "port" {
  description = "Service listening port."
  type        = number
}

output "json" {
  description = "Encoded synthetic service manifest."
  value = jsonencode({
    name = var.service_name
    port = var.port
  })
}
