provider "aws" {
  region = "us-west-2"
}

variable "db_cluster_id" {
  description = "Identifier of an existing Aurora cluster to monitor"
  type        = string
}

resource "aws_sns_topic" "alarms" {
  name = "example-alarms"
}

data "aws_rds_cluster" "db" {
  cluster_identifier = var.db_cluster_id
}

module "alarms" {
  source = "../../modules/rds-aurora-alarms"

  db_cluster_id      = var.db_cluster_id
  db_cluster_members = data.aws_rds_cluster.db.cluster_members
  sns_topic_name     = aws_sns_topic.alarms.name
  tags               = {}
}
