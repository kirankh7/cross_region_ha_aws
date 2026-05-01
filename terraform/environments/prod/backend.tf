# Uncomment and configure before use:
# terraform {
#   backend "s3" {
#     bucket         = "your-tfstate-bucket"
#     key            = "ha-aws/prod/terraform.tfstate"
#     region         = "us-east-1"
#     encrypt        = true
#     dynamodb_table = "terraform-locks"
#   }
# }
