terraform {
  backend "s3" {
    bucket       = "jumptotech-terraform-state-12343"
    key          = "dev/network/terraform.tfstate"
    region       = "us-east-2"
    encrypt      = true
    use_lockfile = true
  }
}
