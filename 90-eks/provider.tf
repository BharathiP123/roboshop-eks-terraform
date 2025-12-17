terraform {
  backend "s3" {
    bucket = "bpotla-remotestate-backend-terraform-state"
    key    = "roboshop-dev-eks"
    region = "us-east-1"
    use_lockfile = true
    encrypt = true
  }


  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = "6.23.0"
    }
  }
}


provider "aws" {
  # Configuration options
  region = "us-east-1"
}

