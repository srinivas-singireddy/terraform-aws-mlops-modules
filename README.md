# terraform-aws-mlops-modules

Versioned Terraform modules for the
[MLOps platform on AWS EKS](https://github.com/srinivas-singireddy/mlops-platform-aws-eks).

| Module | Purpose | Latest |
|---|---|---|
| [eks-vpc](modules/eks-vpc) | EKS-ready VPC with shared NAT and S3 endpoint | `eks-vpc-v1.0.0` |
| [irsa-role](modules/irsa-role) | IAM role for one Kubernetes service account (IRSA) | `irsa-role-v1.0.0` |

## Using a module

Reference a released tag, never a branch:

    source = "git::https://github.com/srinivas-singireddy/terraform-aws-mlops-modules.git//modules/eks-vpc?ref=eks-vpc-v1.0.0"

## Versioning

Semantic versioning per module (`<module>-vMAJOR.MINOR.PATCH`):
- **MAJOR**: breaking change, callers must change their code
- **MINOR**: new, backwards-compatible features
- **PATCH**: fixes, no interface change

Release tags are protected and never moved. See [CHANGELOG.md](CHANGELOG.md).

## Checks

Every pull request runs `terraform fmt`, `validate` (modules and examples),
`tflint` and a check that each module README matches `terraform-docs` output.
No cloud credentials are involved: this repo never applies anything.


After changing a module's inputs or outputs, regenerate its README:

    terraform-docs markdown table --lockfile=false --output-file README.md --output-mode inject modules/<name>