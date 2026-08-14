terraform {
  required_version = "~> 1.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  backend "s3" {
    bucket         = "terraform-devopslab-870550636523"
    key            = "dev2/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "terraform-dev-state-table"
  }
}

provider "aws" {
  region  = "us-east-1"
  profile = "default"
}
