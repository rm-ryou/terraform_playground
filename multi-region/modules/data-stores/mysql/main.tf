resource "aws_db_instance" "main" {
  identifier_prefix = "play-ground"
  allocated_storage = 10
  instance_class    = "db.t2.micro"

  backup_retention_period = var.backup_retention_period

  replicate_source_db = var.replicate_source_db

  engine   = var.replicate_source_db == null ? "mysql" : null
  db_name  = var.replicate_source_db == null ? var.db_name : null
  username = var.replicate_source_db == null ? var.db_username : null
  password = var.replicate_source_db == null ? var.db_password : null
}
