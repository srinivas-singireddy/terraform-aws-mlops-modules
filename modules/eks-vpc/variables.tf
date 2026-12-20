variable "name" {
  description = "Name prefix for all resources, e.g. \"mlops-lab\" gives \"mlops-lab-vpc\", \"mlops-lab-nat-gw\"."
  type        = string

  validation {
    condition     = can(regex("^[a-z0-9][a-z0-9-]{1,30}[a-z0-9]$", var.name))
    error_message = "name must be 3-32 characters: lowercase letters, digits and hyphens, not starting or ending with a hyphen."
  }
}

variable "vpc_cidr" {
  description = "IPv4 CIDR block of the VPC, e.g. \"10.0.0.0/16\"."
  type        = string

  validation {
    condition     = can(cidrhost(var.vpc_cidr, 0))
    error_message = "vpc_cidr must be a valid IPv4 CIDR block."
  }
}

variable "azs" {
  description = "Availability zones. Subnet i (public and private) is placed in azs[i]."
  type        = list(string)

  validation {
    condition     = length(var.azs) >= 1
    error_message = "azs must contain at least one availability zone."
  }
}

variable "public_subnet_cidrs" {
  description = "CIDR blocks of the public subnets, one per AZ in order. The single NAT gateway is placed in the first one."
  type        = list(string)

  validation {
    condition     = length(var.public_subnet_cidrs) >= 1 && alltrue([for c in var.public_subnet_cidrs : can(cidrhost(c, 0))])
    error_message = "public_subnet_cidrs needs at least one valid IPv4 CIDR block (the NAT gateway goes into the first)."
  }
}

variable "private_subnet_cidrs" {
  description = "CIDR blocks of the private subnets (EKS nodes), one per AZ in order."
  type        = list(string)

  validation {
    condition     = alltrue([for c in var.private_subnet_cidrs : can(cidrhost(c, 0))])
    error_message = "private_subnet_cidrs must contain valid IPv4 CIDR blocks."
  }
}

variable "cluster_name" {
  description = "EKS cluster name used for the karpenter.sh/discovery tag on private subnets. Defaults to var.name."
  type        = string
  default     = null
}

variable "tags" {
  description = "Extra tags for every resource in this module. The module's own Name and subnet-role tags take precedence."
  type        = map(string)
  default     = {}
}