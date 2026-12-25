terraform {
  backend "s3" {
    bucket       = "project-03-terraform-267278680285-eun1-state"
    key          = "project-03/dev/terraform.tfstate"
    region       = "eu-north-1"
    encrypt      = true
    use_lockfile = true
  }
}