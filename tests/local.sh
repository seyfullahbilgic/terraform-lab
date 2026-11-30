#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
terraform fmt -check -recursive
sandbox=$(mktemp -d)
trap 'rm -rf -- "$sandbox"' EXIT
cp ./*.tf .terraform.lock.hcl "$sandbox/"
cp -r modules "$sandbox/"
cd "$sandbox"
export TF_IN_AUTOMATION=1
terraform init -input=false -lockfile=readonly
terraform validate
if terraform plan -input=false -var 'service_name=Invalid Name' >invalid.log 2>&1; then
  echo 'Unexpected success for an invalid service name' >&2
  exit 1
fi
grep -F 'Use a lowercase DNS label' invalid.log
terraform plan -input=false -out=local.tfplan
terraform show -json local.tfplan | jq -e '
  (.resource_changes | length == 1)
  and (.resource_changes[0].address == "local_file.manifest")
  and (.resource_changes[0].change.actions == ["create"])
' >/dev/null
terraform apply -input=false local.tfplan
terraform state list | grep -Fx local_file.manifest
terraform output -json service_name | jq -e '. == "example-api"' >/dev/null
jq -e '. == {"name":"example-api","port":8080}' generated/service.json >/dev/null
terraform plan -input=false -detailed-exitcode
terraform destroy -input=false -auto-approve
test ! -e generated/service.json
echo 'Provider, validation, plan, saved plan apply, state and no-change plan passed'
