# Minimal example: how a root module calls eks-vpc. Used by CI for validate/tflint.
provider "aws" {
  region = "eu-central-1"
}

module "eks_vpc" {
  source = "../../modules/eks-vpc"

  name                 = "example"
  vpc_cidr             = "10.0.0.0/16"
  azs                  = ["eu-central-1a", "eu-central-1b"]
  public_subnet_cidrs  = ["10.0.0.0/24", "10.0.1.0/24"]
  private_subnet_cidrs = ["10.0.10.0/24", "10.0.11.0/24"]

  tags = { Owner = "platform-team" }
}

output "vpc_id" {
  value = module.eks_vpc.vpc_id
}