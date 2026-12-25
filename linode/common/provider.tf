terraform {
  required_providers {
    linode = {
      source  = "linode/linode"
      version = "~> 4.11"
    }
  }
}

variable "linode_token" {
  type      = string
  sensitive = true
}

provider "linode" {
  token = var.linode_token
}
