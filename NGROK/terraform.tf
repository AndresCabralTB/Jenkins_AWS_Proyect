terraform {
  required_providers {
    ngrok = {
      source  = "ngrok/ngrok"
      version = ">= 0.8.1"
    }
  }
}

provider "ngrok" {}