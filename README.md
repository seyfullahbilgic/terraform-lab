# Terraform Lab

[![Main CI](https://github.com/seyfullahbilgic/terraform-lab/actions/workflows/ci.yml/badge.svg?branch=main)](https://github.com/seyfullahbilgic/terraform-lab/actions/workflows/ci.yml?query=branch%3Amain)

Practice providers, typed and validated variables, a reusable module, outputs, local state, and saved plans. The only managed resource is a JSON file produced by the HashiCorp local provider.

## Walkthrough

Requires Terraform 1.13.x and access to the public provider registry.

```sh
terraform init
terraform fmt -check -recursive
terraform validate
terraform plan -var 'service_name=demo-web' -out=local.tfplan
terraform show local.tfplan
terraform apply local.tfplan
terraform output
terraform state list
cat generated/service.json
terraform destroy -var 'service_name=demo-web'
```

Expect one planned addition, `local_file.manifest`. The generated file records `demo-web` and port `8080`. The invalid input `terraform plan -var 'port=80'` should fail variable validation.

## State and reproducibility

Commit the provider lock file. Treat state and plans as sensitive even when outputs are masked. Local state is ignored by Git for this exercise. Use an approved remote backend, access control, locking and backups for shared environments. Review a saved plan and apply that same plan. Run formatting and validation in CI, and keep resource definitions small enough to review.

Run `bash tests/local.sh` with Terraform and jq. It uses a temporary directory and verifies plan contents, local apply, state, output, idempotency and cleanup.

[Maintainer website](https://seyfullahbilgic.com)

## License

[Apache License 2.0](LICENSE)
