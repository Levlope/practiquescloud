output "public_instance_ids" {
  description = "IDs de les instàncies EC2 desplegades a les subxarxes públiques"
  value       = aws_instance.public[*].id
}

output "public_instance_public_ips" {
  description = "Adreces IP públiques de les instàncies EC2 públiques"
  value       = aws_instance.public[*].public_ip
}

output "public_instance_private_ips" {
  description = "Adreces IP privades de les instàncies EC2 públiques"
  value       = aws_instance.public[*].private_ip
}

output "private_instance_ids" {
  description = "IDs de les instàncies EC2 desplegades a les subxarxes privades"
  value       = aws_instance.private[*].id
}

output "private_instance_public_ips" {
  description = "Adreces IP públiques de les instàncies EC2 privades"
  value       = aws_instance.private[*].public_ip
}

output "private_instance_private_ips" {
  description = "Adreces IP privades de les instàncies EC2 privades"
  value       = aws_instance.private[*].private_ip
}

output "s3_bucket_name" {
  description = "Nom del bucket S3 creat si create_s3_bucket està activat"
  value       = length(aws_s3_bucket.project_bucket) > 0 ? aws_s3_bucket.project_bucket[0].bucket : "No creat (create_s3_bucket = false)"
}