provider "aws" {
  region = "us-east-1"

  default_tags {
    tags = {
      project  = "terraform-security-test"
      scenario = "s3-default"
    }
  }
}
