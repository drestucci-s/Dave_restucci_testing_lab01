variable "aws_region" {
  type        = string
  default     = "us-east-1"
  description = "AWS region"
}

variable "instance_type" {
  type        = string
  default     = "t3.micro"
  description = "EC2 instance type"
}

variable "ami_id" {
  type        = string
  default     = "ami-0c55b159cbfafe1f0"
  description = "Ubuntu 22.04 LTS AMI ID (us-east-1)"
}

variable "key_name" {
  type        = string
  description = "EC2 Key Pair name"
}