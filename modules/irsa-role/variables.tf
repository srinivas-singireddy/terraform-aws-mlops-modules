variable "name" {
  description = "Name of the IAM role, e.g. \"tempo-mlops-lab\". Used exactly as given, no prefix or suffix is added."
  type        = string

  validation {
    condition     = can(regex("^[A-Za-z0-9_+=,.@-]{1,64}$", var.name))
    error_message = "name must be 1-64 characters: letters, digits and _+=,.@- (IAM role name rules)."
  }
}

variable "oidc_provider_arn" {
  description = "ARN of the EKS cluster's IAM OIDC provider. The issuer host in the trust conditions is derived from it."
  type        = string

  validation {
    condition     = can(regex("^arn:[^:]+:iam::[0-9]{12}:oidc-provider/.+$", var.oidc_provider_arn))
    error_message = "oidc_provider_arn must look like arn:aws:iam::<account-id>:oidc-provider/<issuer-host-and-path>."
  }
}

variable "namespace" {
  description = "Kubernetes namespace of the service account that may assume the role. Wildcards are rejected."
  type        = string

  validation {
    condition     = can(regex("^[a-z0-9]([a-z0-9-]{0,61}[a-z0-9])?$", var.namespace))
    error_message = "namespace must be one exact Kubernetes namespace name (no wildcards)."
  }
}

variable "service_account" {
  description = "Kubernetes service account that may assume the role. Wildcards are rejected."
  type        = string

  validation {
    condition     = can(regex("^[a-z0-9]([a-z0-9.-]{0,251}[a-z0-9])?$", var.service_account))
    error_message = "service_account must be one exact Kubernetes service account name (no wildcards)."
  }
}

variable "inline_policies" {
  description = "Inline policies to embed in the role: policy name => policy JSON."
  type        = map(string)
  default     = {}
}

variable "policy_arns" {
  description = "Managed policies to attach: static label => policy ARN. A map, because the ARN may be unknown at plan time while for_each needs known keys."
  type        = map(string)
  default     = {}
}

variable "tags" {
  description = "Tags for the IAM role."
  type        = map(string)
  default     = {}
}