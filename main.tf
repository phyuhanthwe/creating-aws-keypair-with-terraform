locals {
  development_id = lower("${var.development_name}-${random_string.suffix.result}")
}

resource "random_string" "suffix" {
  length  = 4
  special = false
}

resource "tls_private_key" "rsa-key" {
  algorithm = "RSA"
  rsa_bits  = 4096
}

resource "aws_key_pair" "this" {
  count      = var.create_ec2_ssh_keypair ? 1 : 0
  key_name   = "${var.ec2_ssh_keypair_name}-keypair"
  public_key = tls_private_key.rsa-key.public_key_openssh

  tags = merge(
    { Name = "${var.friendly_name}-keypair" },
    { Name = "${var.ec2_ssh_keypair_name}-keypair" },
    var.common_tags
  )
}

resource "local_file" "private_key" {
  content  = tls_private_key.rsa-key.private_key_openssh
  filename = "${path.root}/generated/${local.development_id}-key.pem"

  provisioner "local-exec" {
    command = "chmod 400 ${path.root}/generated/${local.development_id}-key.pem"
  }
}
