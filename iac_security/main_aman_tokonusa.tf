# TokoNusa | Contoh baseline kontrol konfigurasi S3
# Untuk pemindaian statis lokal. Nama bucket hanya placeholder.
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}
provider "aws" { region = "ap-southeast-1" }
resource "aws_s3_bucket" "tokonusa_produk" {
  bucket = "tokonusa-demo-placeholder-jangan-apply"
}
resource "aws_s3_bucket_ownership_controls" "tokonusa" {
  bucket = aws_s3_bucket.tokonusa_produk.id
  rule { object_ownership = "BucketOwnerEnforced" }
}
resource "aws_s3_bucket_public_access_block" "tokonusa" {
  bucket                  = aws_s3_bucket.tokonusa_produk.id
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}
resource "aws_s3_bucket_server_side_encryption_configuration" "tokonusa" {
  bucket = aws_s3_bucket.tokonusa_produk.id
  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}
