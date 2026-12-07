# TokoNusa | Skenario awal sengaja lemah untuk analisis statis
# TIDAK untuk diterapkan ke AWS; jangan jalankan terraform apply.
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
resource "aws_s3_bucket_public_access_block" "tokonusa" {
  bucket                  = aws_s3_bucket.tokonusa_produk.id
  block_public_acls       = false
  block_public_policy     = false
  ignore_public_acls      = false
  restrict_public_buckets = false
}
# Tidak ada ownership_controls atau deklarasi enkripsi eksplisit.
