output "manifest_path" {
  description = "Path of the generated local manifest."
  value       = local_file.manifest.filename
}

output "service_name" {
  description = "Name recorded by the module."
  value       = var.service_name
}
