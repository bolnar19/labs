# checkov

## Description
Checkov is an Infrastructure as Code (IaC) security scanner. It analyzes Terraform configurations and detects security, compliance, and best practice issues before resources are created in the target cloud provider.

## Releases:
* https://github.com/bridgecrewio/checkov/releases

## Execute with docker:

* Run with docker

```bash
# root folder
cd labs
docker run --rm -v terraform/clouds:/workspace bridgecrew/checkov:latest -d /workspace/aws --framework terraform --compact
```

* Run with docker-compose

```bash
# Run compose
cd terraform/checkov
docker compose run --rm checkov
```
