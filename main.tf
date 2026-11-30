provider "local" {}

module "manifest" {
  source       = "./modules/service_manifest"
  service_name = var.service_name
  port         = var.port
}

resource "local_file" "manifest" {
  filename             = "${path.root}/generated/service.json"
  content              = module.manifest.json
  file_permission      = "0644"
  directory_permission = "0755"
}
