provider "aws" {
 region = "us-east-2" #ohio
}
resource "aws_s3_bucket" "example" {
 bucket = "viktoriya-terraform-bofa-15thdec2026"
}

resource "aws_s3_object" "example" {
    bucket = aws_s3_bucket.example.id
    key = "viktoriya_data/" # the trailing slash makes is appear as a folder
    content = "" # empty object
}