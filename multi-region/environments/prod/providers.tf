provider "aws" {
  region = "ap-northeast-1"
  alias  = "primary"
}

provider "aws" {
  region = "ap-northeast-2"
  alias  = "replica"
}
