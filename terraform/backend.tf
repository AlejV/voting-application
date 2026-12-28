terraform {
  backend "s3" {
    bucket       = "alexv-voting-app-bucket"
    key          = "voting-app/terraform.tfstate"
    region       = "eu-central-1"
    encrypt      = true
    use_lockfile = true
  }
}