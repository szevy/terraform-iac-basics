terraform {
  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.4"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.6"
    }
  }
}

provider "local" {}
provider "random" {}

# Generate a random ID for uniqueness
resource "random_id" "deployment" {
  byte_length = 4
}

# Create a config file using variables
resource "local_file" "config" {
  content = templatefile("${path.module}/templates/config.tftpl", {
    project_name    = var.project_name
    environment     = var.environment
    instance_count  = var.instance_count
    deployment_id   = random_id.deployment.hex
  })
  filename = "${path.module}/output/config.txt"
}

# Create individual node files based on instance_count
resource "local_file" "nodes" {
  count    = var.instance_count
  content  = "Node ${count.index + 1} for ${var.project_name} (${var.environment})"
  filename = "${path.module}/output/node-${count.index + 1}.txt"
}
