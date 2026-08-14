resource "aws_s3_bucket" "demo" {
  bucket = "terraform-remote-state-demo2-870550636523"
  tags = {
    "Name"  = "terraform-remote-state-demo2"
    "Owner" = "ianco"
  }
}
