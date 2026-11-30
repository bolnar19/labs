terraform {
  required_version = ">= 1.6"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 5.0"
    }
  }
}

# Así se ve un provider normal, contra Azure real:
#
# provider "azurerm" {
#   features {}
#   subscription_id = "<tu-subscription-id>"
#   # La autenticación sale de `az login` (o de un service principal / OIDC en un pipeline).
# }
#
# Y así se ve el mismo provider apuntando a Floci, en tu computadora:
provider "azurerm" {
  features {}

  # 1. En vez de la nube pública de Azure, Terraform le pide a Floci
  #    todas las direcciones (ARM, login, storage) en localhost.
  metadata_host = "localhost:4577"

  # 2. No usa tu sesión de `az login`: no puede tocar tu Azure real.
  use_cli = false

  # 3. No intenta registrar resource providers (en azurerm 3.x esto era
  #    `skip_provider_registration = true`, que ya no existe en 4 y 5).
  resource_provider_registrations = "none"

  # 4. Credenciales falsas: Floci no las valida y Azure real las rechazaría.
  subscription_id = "00000000-0000-0000-0000-000000000001"
  tenant_id       = "00000000-0000-0000-0000-000000000002"
  client_id       = "00000000-0000-0000-0000-000000000003"
  client_secret   = "fake-secret"
}
