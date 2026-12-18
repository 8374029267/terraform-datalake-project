terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region                      = "us-east-1"
  access_key                  = "test"
  secret_key                  = "test"
  skip_credentials_validation = true
  skip_metadata_api_check     = true
  skip_requesting_account_id  = true
  s3_use_path_style           = true

  endpoints {
    s3 = "http://localhost:4566"
  }
}

locals {
  zones = ["raw", "clean", "final", "archieve"]
}

module "zone" {
  for_each    = toset(local.zones)
  source      = "./modules/s3-bucket"
  bucket_name = "${var.project_name}-${each.key}"
  environment = var.environment
  zone        = each.key
}

resource "aws_s3_object" "sample_data" {
  bucket  = module.zone["raw"].bucket_name
  key     = "sales/sales.csv"
  content = "id,product,amount\n1,laptop,900\n2,phone,500\n3,tablet,300"
}