# Changelog

Each module is versioned separately. Release tags are `<module>-v<MAJOR.MINOR.PATCH>`.

## eks-vpc

### 1.0.0 (2026-12-20)
- Initial release, extracted from `mlops-platform-aws-eks` (`terraform/network/modules/vpc`).
- Input descriptions and validation; new optional inputs `tags` and `cluster_name`
  (defaults keep the previous behaviour).
- Verified behaviour-neutral: the network root, pointed at this module against
  live infrastructure, planned "No changes".


## irsa-role

### 1.0.0 (2026-12-30)
- Initial release: IAM role assumable by exactly one Kubernetes service account,
  with inline policies, attached managed policies, or both.
- Input validation rejects wildcards for namespace and service account.
- Verified against a live cluster: replacing two hand-written roles in
  `mlops-platform-aws-eks` planned 4 moved, 0 to add, 0 to change, 0 to destroy.