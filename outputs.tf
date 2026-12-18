output "zone_buckets" {
  value = { for zone, m in module.zone : zone => m.bucket_name }
}

output "sample_file" {
  value = aws_s3_object.sample_data.key
}