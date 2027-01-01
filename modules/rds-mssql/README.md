# AWS RDS MSSQL

This repo defines an [MSSQL RDS database server](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/CHAP_SQLServer.html).  

This repository creates a SQL Server RDS database instance.

## Example Usage
```
module "db" {
  source  = "truemark/modules/aws//modules/rds-mssql"
  version = "~> 0.4"

  account_id             = data.aws_caller_identity.current.account_id
  allocated_storage      = 100
  archive_bucket_name    = "example-data-archive"
  db_options             = []
  engine                 = "sqlserver-se"
  engine_version         = "15.00.4073.23.v1"
  instance_class         = "db.r6i.large"
  instance_name          = "example"
  iops                   = null
  kms_key_id             = data.aws_kms_alias.db.target_key_arn
  major_engine_version   = "15.00"
  parameter_group_family = "sqlserver-se-15.0"
  storage_type           = "gp3"
  subnets                = ["subnet-0613436966e999", "subnet-0613436966ea998"]
  vpc_id                 = "vpc-0a6c8fae7776adb32"

  db_parameters = [
    {
      name         = "max server memory (mb)"
      value        = "123000"
      apply_method = "immediate"
    }
  ]
}
```

## Parameters
The following parameters are supported:

- allocated_storage
- allow_major_version_upgrade
- allowed_cidr_blocks
- allowed_security_groups
- apply_immediately
- archive_bucket_name
- auto_minor_version_upgrade
- backup_retention_period
- backup_window
- character_set_name
- copy_tags_to_snapshot
- create_monitoring_role
- create_security_group
- database_name
- db_parameters
- db_subnet_group_use_name_prefix
- deletion_protection
- domain_id
- egress_cidrs
- engine
- engine_version
- final_snapshot_identifier_prefix
- generate_random_password
- iam_database_authentication_enabled
- iam_partition
- ingress_cidrs
- instance_class
- instance_name
- iops
- kms_key_id
- license_model
- maintenance_window
- major_engine_version
- max_allocated_storage
- monitoring_interval
- monitoring_role_name
- multi_az
- option_group_name
- parameter_group_family
- performance_insights_enabled
- performance_insights_kms_key_id
- permissions_boundary
- port
- publicly_accessible
- random_password_length
- security_group_description
- security_group_tags
- skip_final_snapshot
- snapshot_identifier
- storage_encrypted
- storage_type
- store_master_password_as_secret
- subnet_group_use_name_prefix
- subnets
- tags
- timezone
- username
- vpc_id
- vpc_security_group_ids
