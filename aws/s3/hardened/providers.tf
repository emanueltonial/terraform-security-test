provider "aws" {
  region = "us-east-1"

  default_tags {
    tags = {
      project  = "terraform-security-test"
      scenario = "s3-hardened"
    }
  }
}

# regiao da replica do bucket
provider "aws" {
  alias  = "replica"
  region = "us-west-2"

  default_tags {
    tags = {
      project  = "terraform-security-test"
      scenario = "s3-hardened"
    }
  }
}
