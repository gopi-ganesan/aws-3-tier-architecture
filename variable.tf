variable "cidr_block" {
    description = "The CIDR block for the VPC"
    type        = string
    default     = "10.0.0.0/16"
}

variable "aws_region" {
    description = "AWS region to deploy into"
    type        = string
    default     = "us-east-1" 
}

variable "route_tables" {
    type = map(string)
  default = {
    public_1a  = "public-1a-rt"
    public_1b  = "public-1b-rt"
    private_1a = "private-1a-rt"
    private_2b = "private-2b-rt"
    private_3a = "private-3a-rt"
    private_4b = "private-4b-rt"
  }
}

variable "aws_security_groups" {
  type = map(string)
  default = {
    alb_sg = "alb-security-group_SG1"
    web_sg = "web-security-group_SG2"
    alb_in_gs ="alb-inbound-security-group_SG3"
    app_sg = "app-security-group_SG4"
    db_sg  = "db-security-group_SG5"
  }
}

variable "allowed_ssh_cidrs" {
  description = "List of CIDR blocks allowed to SSH to bastion host"
  type        = list(string)
  default     = ["0.0.0.0/0"]
}

variable "Internet_facing_alb_internal" {
  description = "Whether the ALB is internal"
  type        = bool
  default     = false
}

variable "Internal_alb_internal" {
  description = "Whether the ALB is internal"
  type        = bool
  default     = true
}

