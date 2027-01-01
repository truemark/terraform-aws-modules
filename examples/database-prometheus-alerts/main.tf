provider "aws" {
  region = "us-west-2"
}

resource "aws_prometheus_workspace" "example" {
  alias = "example"
}

module "alerts" {
  source = "../../modules/database-prometheus-alerts"

  namespace               = "example-oracle"
  prometheus_workspace_id = aws_prometheus_workspace.example.id
  database_identifier     = "example"
}
