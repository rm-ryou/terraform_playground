module "primary" {
  source = "../../modules/data-stores/mysql"

  providers = {
    aws = aws.primary
  }

  db_name     = var.db_name
  db_username = var.db_username
  db_password = var.db_password

  backup_retention_period = 1
}

module "replica" {
  source = "../../modules/data-stores/mysql"

  providers = {
    aws = aws.replica
  }

  replicate_source_db = module.primary.arn
}
