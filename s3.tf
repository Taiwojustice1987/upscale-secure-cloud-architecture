#############################################
# S3 BUCKET (SECURE STORAGE)
#############################################

resource "aws_s3_bucket" "secure_bucket" {
  bucket = "${var.project_name}-bucket"

  tags = {
    Name    = "${var.project_name}-bucket"
    Project = var.project_name
  }
}

#############################################
# BLOCK ALL PUBLIC ACCESS (CRITICAL)
#############################################

resource "aws_s3_bucket_public_access_block" "block_public" {
  bucket = aws_s3_bucket.secure_bucket.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

#############################################
# ENABLE SERVER-SIDE ENCRYPTION (KMS)
#############################################

resource "aws_s3_bucket_server_side_encryption_configuration" "encryption" {
  bucket = aws_s3_bucket.secure_bucket.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

#############################################
# VERSIONING (PROTECTION AGAINST DELETION)
#############################################

resource "aws_s3_bucket_versioning" "versioning" {
  bucket = aws_s3_bucket.secure_bucket.id

  versioning_configuration {
    status = "Enabled"
  }
}

#############################################
# OPTIONAL: BUCKET POLICY (LIMIT ACCESS TO IAM ROLE)
#############################################

resource "aws_s3_bucket_policy" "bucket_policy" {
  bucket = aws_s3_bucket.secure_bucket.id

  policy = jsonencode({
    Version = "2012-10-17",
    Statement = [
      {
        Effect = "Allow",
        Principal = {
          AWS = aws_iam_role.lambda_role.arn
        },
        Action = [
          "s3:GetObject",
          "s3:PutObject"
        ],
        Resource = "${aws_s3_bucket.secure_bucket.arn}/*"
      }
    ]
  })
}

#############################################
# OUTPUT
#############################################

output "s3_bucket_name" {
  value = aws_s3_bucket.secure_bucket.bucket
}