############
# data.tf #
###########

data "aws_partition" "current" {}

data "aws_availability_zones" "available" {
  state = "available"
}

data "aws_kms_key" "rds" {
  key_id = var.kms_key_id != null ? var.kms_key_id : "alias/aws/rds"
}
