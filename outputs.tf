output "aws_key_pair_id" {
  value = aws_key_pair.this[0].key_pair_id
}

output "aws_key_pair_name" {
  value = aws_key_pair.this[0].key_name
}

output "aws_key_pair_type" {
  value = aws_key_pair.this[0].key_type
}