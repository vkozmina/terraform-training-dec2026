# calling existing s3 bucket using data source (data) vs new bucket creation (resources)
data "aws_s3_bucket" "selected" {
  # bucket = "ashutoshh-tf-test-bucket" # use existing bucket
  bucket = var.viktoriya_bucket
  region = "ap-south-1"
}
# create folder inside bucket
resource "aws_s3_object" "creating_folder" {
  bucket  = data.aws_s3_bucket.selected.id
  region  = data.aws_s3_bucket.selected.region
  content = ""                # empty folder
  key     = "viktoriya_data/" # name of folder (the trailing slash makes it appear as a folder)
}

# uploading file to folder above
resource "aws_s3_object" "uploading_file" {
  bucket = data.aws_s3_bucket.selected.id
  region = data.aws_s3_bucket.selected.region
  key    = "viktoriya_data/viktoriya2.txt" # name of folder
  source = "viktoriya2.txt"
  etag   = filemd5("viktoriya2.txt")
}
# uploading file to folder above (yesterdays)
resource "aws_s3_object" "uploading_file_old" {
  bucket = data.aws_s3_bucket.selected.id
  region = data.aws_s3_bucket.selected.region
  key    = "viktoriya_data/viktoriya.txt" # name of folder
  source = "viktoriya.txt"
  etag   = filemd5("viktoriya.txt")
}