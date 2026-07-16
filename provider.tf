provider "aws" {
  region  = var.AWS_REGION
  profile = "stackprog-dev"
  #   assume_role {
  #   role_arn = "arn:aws:iam::524558748095:role/Engineer"
  # }

  default_tags {
    tags = {
      ManagedBy   = "${var.ManagedBy}"
      Environment = "${var.ENVIRONMENT}"
      CreatedBy   = "${local.RUNNER}"
      Purpose     = "${var.usage}"
    }
  }
}

provider "aws" {
  alias  = "ecs-repo-account"
  region = "us-east-1"

  # profile = "stackprog-aut"
}