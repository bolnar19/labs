# tflint

## Description
TFLint is a Terraform linter that validates Infrastructure as Code (IaC) configurations and detects Terraform-specific issues before infrastructure deployment.
TFLint focuses on Terraform code quality, syntax validation, provider-specific rules, deprecated attributes, and best practices.

## Releases:
* https://github.com/terraform-linters/tflint/releases

## Execute with docker:

* Run with docker

```bash
# root folder
cd labs

# Run without ".tflint.hcl" file
docker run --rm -v $(pwd):/workspace -w /workspace/terraform/clouds/ ghcr.io/terraform-linters/tflint:latest --recursive

# Run docker with init and file ".tflint.hcl", all folders recursive
docker run --rm -v $(pwd):/workspace -w /workspace/terraform/clouds/ -t --entrypoint /bin/sh ghcr.io/terraform-linters/tflint -c "tflint --init --config /workspace/terraform/tflint/.tflint.hcl && tflint --config /workspace/terraform/tflint/.tflint.hcl --recursive"

# Run docker with init and file ".tflint.hcl", specific folder
docker run --rm -v $(pwd):/workspace -w /workspace/terraform/clouds/aws/environments/dev -t --entrypoint /bin/sh ghcr.io/terraform-linters/tflint -c "tflint --init --config /workspace/terraform/tflint/.tflint.hcl && tflint --config /workspace/terraform/tflint/.tflint.hcl"
```

* Run with docker-compose

```bash
# Run compose
docker compose run --rm tflint

# Run compose with ".tflint.hcl" file
docker compose run --rm --entrypoint /bin/sh tflint -c "tflint --init --config /workspace/tflint/.tflint.hcl && tflint --config /workspace/tflint/.tflint.hcl --recursive"
```
