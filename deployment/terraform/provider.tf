terraform {
  required_version = ">= 1.6.6"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.13.0"
    }
  }
  backend "s3" {
    bucket         = "s3-dax-reactive-poc-terraform"
    key            = "terraform.tfstate"
    region         = "us-east-1"
    encrypt        = true
    dynamodb_table = "dynamo-dax-reactive-poc-terraform-lock"
  }
}

provider "aws" {
  region = "us-east-1"
  alias  = "main"
  profile = "poc"
}