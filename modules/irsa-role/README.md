# irsa-role

IAM role that exactly one Kubernetes service account can assume (IRSA), with
the caller's permissions as inline policies, attached managed policies, or both.

## Design choices

- **One role, one service account.** The trust policy matches `sub` and `aud`
  with `StringEquals`, and wildcards in the inputs are rejected.
- **The role name is used as given**, so existing service account annotations
  that contain the role ARN keep working.
- **`policy_arns` is a map, not a list.** A policy created in the same apply has
  no known ARN at plan time, and `for_each` needs keys that are known.
- **Permissions stay with the caller.** For well-known add-ons with curated
  policies (EBS CSI, AWS Load Balancer Controller), prefer the public
  `terraform-aws-modules/iam` module.

## Usage

```hcl
module "tempo_irsa" {
  source = "git::https://github.com/srinivas-singireddy/terraform-aws-mlops-modules.git//modules/irsa-role?ref=irsa-role-v1.0.0"

  name              = "tempo-mlops-lab"
  oidc_provider_arn = module.eks.oidc_provider_arn
  namespace         = "monitoring"
  service_account   = "tempo"

  inline_policies = { "tempo-s3-access" = data.aws_iam_policy_document.tempo_s3.json }
}
```

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
| ---- | ------- |
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.6 |
| <a name="requirement_aws"></a> [aws](#requirement\_aws) | >= 5.80 |

## Providers

| Name | Version |
| ---- | ------- |
| <a name="provider_aws"></a> [aws](#provider\_aws) | >= 5.80 |

## Modules

No modules.

## Resources

| Name | Type |
| ---- | ---- |
| [aws_iam_role.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/iam_role) | resource |
| [aws_iam_role_policy.inline](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/iam_role_policy) | resource |
| [aws_iam_role_policy_attachment.managed](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/iam_role_policy_attachment) | resource |
| [aws_iam_policy_document.assume](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/iam_policy_document) | data source |

## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_inline_policies"></a> [inline\_policies](#input\_inline\_policies) | Inline policies to embed in the role: policy name => policy JSON. | `map(string)` | `{}` | no |
| <a name="input_name"></a> [name](#input\_name) | Name of the IAM role, e.g. "tempo-mlops-lab". Used exactly as given, no prefix or suffix is added. | `string` | n/a | yes |
| <a name="input_namespace"></a> [namespace](#input\_namespace) | Kubernetes namespace of the service account that may assume the role. Wildcards are rejected. | `string` | n/a | yes |
| <a name="input_oidc_provider_arn"></a> [oidc\_provider\_arn](#input\_oidc\_provider\_arn) | ARN of the EKS cluster's IAM OIDC provider. The issuer host in the trust conditions is derived from it. | `string` | n/a | yes |
| <a name="input_policy_arns"></a> [policy\_arns](#input\_policy\_arns) | Managed policies to attach: static label => policy ARN. A map, because the ARN may be unknown at plan time while for\_each needs known keys. | `map(string)` | `{}` | no |
| <a name="input_service_account"></a> [service\_account](#input\_service\_account) | Kubernetes service account that may assume the role. Wildcards are rejected. | `string` | n/a | yes |
| <a name="input_tags"></a> [tags](#input\_tags) | Tags for the IAM role. | `map(string)` | `{}` | no |

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_role_arn"></a> [role\_arn](#output\_role\_arn) | ARN of the role, for the service account annotation eks.amazonaws.com/role-arn. |
| <a name="output_role_name"></a> [role\_name](#output\_role\_name) | Name of the role. |
<!-- END_TF_DOCS -->