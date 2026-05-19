output "volume_id" {
  description = "ID du volume EBS cree"
  value       = aws_ebs_volume.data.id
}

output "volume_attachment_id" {
  description = "ID de l'attachement du volume"
  value       = aws_volume_attachment.data.id
}