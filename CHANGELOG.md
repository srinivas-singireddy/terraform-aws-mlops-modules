# Changelog

Each module is versioned separately. Release tags are `<module>-v<MAJOR.MINOR.PATCH>`.

## eks-vpc

### 1.0.0 (2026-12-20)
- Initial release, extracted from `mlops-platform-aws-eks` (`terraform/network/modules/vpc`).
- Input descriptions and validation; new optional inputs `tags` and `cluster_name`
  (defaults keep the previous behaviour).
- Verified behaviour-neutral: the network root, pointed at this module against
  live infrastructure, planned "No changes".