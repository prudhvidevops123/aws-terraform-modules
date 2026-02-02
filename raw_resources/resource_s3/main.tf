resource "aws_s3_bucket" "s3bucket" {
  bucket = var.s3bucket_name
}
output "s3bucket_id" {
  value = aws_s3_bucket.s3bucket.id
}