output "main_bucket" {
  value = aws_s3_bucket.main.id
}

output "logs_bucket" {
  value = aws_s3_bucket.logs.id
}

output "replica_bucket" {
  value = aws_s3_bucket.replica.id
}
