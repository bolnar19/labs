#!/bin/bash

set -e

START_ALL=$(date +%s)

# Paths
CLOUD_NAME="${1:-aws}"
ENVIRONMENT="${2:-dev}"

CLOUD_ROOT="../clouds/${CLOUD_NAME}"
CLOUD_ENV="${CLOUD_ROOT}/environments/${ENVIRONMENT}"

# Colors
GREEN='\033[0;32m'
RED='\033[0;31m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m'

# Functions
run_step() {

    STEP_NAME="$1"
    COMMAND="$2"

    echo
    echo
    echo -e "${BLUE}====================================================${NC}"
    echo -e "${YELLOW}[STEP]${NC} $STEP_NAME"
    echo -e "${BLUE}[CMD ]${NC} $COMMAND"

    START=$(date +%s)
    eval "$COMMAND"
    END=$(date +%s)

    echo -e "${GREEN}[ TIME ]${NC} $STEP_NAME ($((END - START))s)"
}

# Start
if [ ! -d "$CLOUD_ENV" ]; then

    echo
    echo -e "${RED}ERROR:${NC} Environment not found"
    echo "Path: $CLOUD_ENV"

    exit 1

fi

cd "$(dirname "$0")"

echo
echo -e "${GREEN}#####################################################################${NC}"
echo
echo -e "${GREEN}Terraform Validation Pipeline${NC}"
echo "Terraform root : $(realpath $CLOUD_ROOT)"
echo "Cloud provider : ${CLOUD_NAME}"
echo "Environment    : ${ENVIRONMENT}"
echo "Terraform path : ${CLOUD_ENV}"
echo
echo -e "${GREEN}#####################################################################${NC}"

# Format
run_step \
  "Terraform Format Check" \
  "terraform fmt -check -recursive -diff ${CLOUD_ROOT} || true"

run_step \
  "Terraform Format Applying" \
  "terraform fmt -recursive ${CLOUD_ROOT}"

# Cloud env
cd "${CLOUD_ENV}"

# Validation
run_step \
  "Terraform Init" \
  "terraform init -input=false"

run_step \
  "Terraform Validate" \
  "terraform validate"

run_step \
  "Terraform Plan" \
  "terraform plan -input=false"


# TFLint
run_step \
  "TFLint Scan" \
  "docker run --rm -v $(realpath ../../..):/workspace -w /workspace/clouds/${CLOUD_NAME}/environments/${ENVIRONMENT} ghcr.io/terraform-linters/tflint:latest"


# checkov
run_step \
  "Checkov Scan" \
  "docker run --rm -v $(realpath ../../..):/workspace bridgecrew/checkov:latest -d /workspace/${CLOUD_NAME} --framework terraform --compact || true"

END_ALL=$(date +%s)

# Summary
echo
echo -e "${GREEN}####################################################${NC}"
echo -e "${GREEN}Validation completed ($((END_ALL - START_ALL))s) ${NC}"
echo -e "${GREEN}####################################################${NC}"
