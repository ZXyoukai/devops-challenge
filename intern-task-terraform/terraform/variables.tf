variable "aws_region" {
  description = "AWS region. ami_id must exist in this region."
  type        = string
  default     = "us-east-1"
}

variable "vpc_cidr" {
  description = "CIDR block of the VPC. The public subnet is carved out of it."
  type        = string
  default     = "10.0.0.0/16"

  validation {
    condition     = can(cidrsubnet(var.vpc_cidr, 8, 0))
    error_message = "vpc_cidr must be an IPv4 CIDR block with room for a subnet 8 bits smaller, such as 10.0.0.0/16."
  }
}

# No default on purpose: a guess would either lock you out or let others in.
variable "ssh_allowed_cidr" {
  description = "IPv4 CIDR allowed to reach SSH, such as 203.0.113.10/32."
  type        = string
  nullable    = false

  validation {
    condition     = can(cidrnetmask(var.ssh_allowed_cidr)) && try(tonumber(split("/", var.ssh_allowed_cidr)[1]) >= 16, false)
    error_message = "ssh_allowed_cidr must be an IPv4 CIDR of /16 or narrower. 0.0.0.0/0 is not accepted."
  }
}
