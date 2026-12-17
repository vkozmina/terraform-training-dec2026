# using data source to call existing resource
# aka data instead of resources - existing bucket name
data "aws_s3_bucket" "call_existing_bucket" {
    bucket = "ashutoshh-tf-test-bucket"
    region = "ap-south-1"
}

# create folder inside bucket
resource "aws_s3_object" "example_obj_create" {
    bucket = data.aws_s3_bucket.call_existing_bucket.id
    key = "viktoriya_data/" # the trailing slash makes is appear as a folder
    content = "" # empty object
    region = "ap-south-1"
}

# write code to upload a file viktoriya.txt to above folder we created 
resource "aws_s3_object" "upload_file" {
  bucket = data.aws_s3_bucket.call_existing_bucket.id
  key    = "viktoriya_data/viktoriya.txt" 
  source = "viktoriya.txt"
  etag = filemd5("viktoriya.txt")
  region = "ap-south-1"
}