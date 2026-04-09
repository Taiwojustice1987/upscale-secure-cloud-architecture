#############################################
# IAM ROLE FOR LAMBDA (CORE IDENTITY)
#############################################

resource "aws_iam_role" "lambda_role" {
  name = "upscale-lambda-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17",
    Statement = [
      {
        Effect = "Allow",
        Action = "sts:AssumeRole",
        Principal = {
          Service = "lambda.amazonaws.com"
        }
      }
    ]
  })

  tags = {
    Project = var.project_name
  }
}

#############################################
# AWS MANAGED POLICY (BASIC EXECUTION)
#############################################

resource "aws_iam_role_policy_attachment" "lambda_basic" {
  role       = aws_iam_role.lambda_role.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"
}

#############################################
# CUSTOM POLICY (LEAST PRIVILEGE)
#############################################

resource "aws_iam_policy" "custom_policy" {
  name        = "upscale-custom-policy"
  description = "Least privilege policy for Lambda to access S3 and logs"

  policy = jsonencode({
    Version = "2012-10-17",
    Statement = [

      #################################
      # CloudWatch Logs (explicit control)
      #################################
      {
        Effect = "Allow",
        Action = [
          "logs:CreateLogStream",
          "logs:PutLogEvents"
        ],
        Resource = "*"
      },

      #################################
      # S3 ACCESS (RESTRICTED)
      #################################
      {
        Effect = "Allow",
        Action = [
          "s3:GetObject",
          "s3:PutObject"
        ],
        Resource = "arn:aws:s3:::${var.project_name}-bucket/*"
      },

      #################################
      # OPTIONAL: List bucket (safe)
      #################################
      {
        Effect = "Allow",
        Action = [
          "s3:ListBucket"
        ],
        Resource = "arn:aws:s3:::${var.project_name}-bucket"
      }

    ]
  })

  tags = {
    Project = var.project_name
  }
}

#############################################
# ATTACH CUSTOM POLICY TO ROLE
#############################################

resource "aws_iam_role_policy_attachment" "custom_attach" {
  role       = aws_iam_role.lambda_role.name
  policy_arn = aws_iam_policy.custom_policy.arn
}

#############################################
# OUTPUTS (OPTIONAL BUT USEFUL)
#############################################

output "lambda_role_arn" {
  value = aws_iam_role.lambda_role.arn
}