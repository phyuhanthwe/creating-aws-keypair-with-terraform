variable "aws_region" {
  type    = string
  default = ""
}

variable "development_name" {
  type    = string
  default = "demo"
}

variable "create_ec2_ssh_keypair" {
  type    = bool
  default = true
}

variable "ec2_ssh_keypair_name" {
  type    = string
  default = "master"
}

variable "friendly_name" {
  type    = string
  default = "demo"
}

variable "common_tags" {
  type    = map(string)
  default = {}
}