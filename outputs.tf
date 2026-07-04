output "deployment_id" {
  description = "The randomly generated deployment ID"
  value       = random_id.deployment.hex
}

output "config_file_path" {
  description = "Path to the generated config file"
  value       = local_file.config.filename
}

output "node_count" {
  description = "Number of node files created"
  value       = var.instance_count
}

output "node_files" {
  description = "List of created node file paths"
  value       = local_file.nodes[*].filename
}
