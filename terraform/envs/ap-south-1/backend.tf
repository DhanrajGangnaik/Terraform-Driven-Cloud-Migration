terraform {
  backend "s3" {
    bucket         = "aws-showcase-dr-terraform-state"
    key            = "ap-south-1/terraform.tfstate"
    region         = "ap-south-1"
    dynamodb_table = "terraform-locks"
    encrypt        = true
  }
}