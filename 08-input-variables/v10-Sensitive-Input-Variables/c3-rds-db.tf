# Warning: Never check sensitive values like usernames and passwords into source control.
resource "aws_db_instance" "db1" {
  allocated_storage   = 5
  engine              = "mysql"
  instance_class      = "db.t2.micro"
  identifier          = "mydb1"
  username            = var.db_username
  password            = var.db_password
  skip_final_snapshot = true
}
