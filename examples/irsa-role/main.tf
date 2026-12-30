# Example: one role using both permission styles. Used by CI for validate/tflint.
# The account ID and OIDC provider ARN are placeholders.
provider "aws" {
  region = "eu-central-1"
}

data "aws_iam_policy_document" "read_bucket" {
  statement {
    actions   = ["s3:GetObject"]
    resources = ["arn:aws:s3:::example-bucket/*"]
  }
}

resource "aws_iam_policy" "read_bucket" {
  name   = "example-read-bucket"
  policy = data.aws_iam_policy_document.read_bucket.json
}

module "irsa_role" {
  source = "../../modules/irsa-role"

  name              = "example-app"
  oidc_provider_arn = "arn:aws:iam::111122223333:oidc-provider/oidc.eks.eu-central-1.amazonaws.com/id/EXAMPLE"
  namespace         = "example"
  service_account   = "app"

  inline_policies = { "read-bucket" = data.aws_iam_policy_document.read_bucket.json }
  policy_arns     = { read_bucket = aws_iam_policy.read_bucket.arn }

  tags = { Owner = "platform-team" }
}

output "role_arn" {
  value = module.irsa_role.role_arn
}