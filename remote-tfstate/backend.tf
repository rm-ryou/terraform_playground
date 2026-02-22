terraform {
  backend "s3" {
    bucket         = "terraform-s3-state-manage"
    key            = "global/s3/terraform.tfstate"
    dynamodb_table = "tf-state-locks"
    region         = "ap-northeast-1"
    encrypt        = true
  }
}
