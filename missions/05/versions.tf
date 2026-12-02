terraform {
  required_version = ">= 1.10, < 2.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
  # Run from Asteria-Vault/missions/05. State stays outside the vault.
  backend "local" {
    path = "../../../asteria-runtime/mission-05.tfstate"
  }
}
