terraform {
  required_version = "~> 1.9"
 
  backend "s3" {
    bucket         = "group1a-tfstate-533595510871"   # YOUR bucket
    key            = "infra/terraform.tfstate"
    region         = "eu-west-1"
    dynamodb_table = "group1a-tflock"                 # YOUR table
    encrypt        = true
  }
 
  required_providers {
    aws = { source = "hashicorp/aws", version = "~> 5.60" }
  }
}


provider "aws" {
  region = var.region

  # Every resource gets these tags without you writing them each time.
  # The Group tag is what makes per-group cost reporting possible.
  default_tags {
    tags = {
      Group     = var.group_name
      Programme = "cloud-internship"
      ManagedBy = "terraform"
    }
  }
}