provider "aws" {
  region = "us-west-2"
}

variable "db_instance_id" {
  description = "Identifier of an existing RDS instance to monitor"
  type        = string
}

variable "replica_db_instance_id" {
  description = "Identifier of an existing read replica to monitor"
  type        = string
}

resource "aws_sns_topic" "alarms" {
  name = "example-alarms"
}

module "alarms" {
  source = "../../modules/rds-postgres-alarms"

  db_instance_id         = var.db_instance_id
  replica_db_instance_id = var.replica_db_instance_id
  sns_topic_name         = aws_sns_topic.alarms.name
}
