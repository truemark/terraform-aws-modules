locals {
  master_password = var.master_password != null ? var.master_password : random_password.master_password.result

  instances = {
    for n in range(1, var.replica_count + 2) :
    n => merge(
      {
        #identifier                            = n == 1 ? var.name : "${var.name}-${n}"       
        identifier                 = "${var.name}-${n}"
        instance_class             = var.instance_class
        publicly_accessible        = false
        db_parameter_group_name    = var.db_parameter_group_name == null ? one(aws_db_parameter_group.db[*].name) : var.db_parameter_group_name
        auto_minor_version_upgrade = var.auto_minor_version_upgrade
        ca_cert_identifier         = var.ca_cert_identifier
        monitoring_interval        = 60
      },
      n == 1 ? {} : { promotion_tier = var.promotion_tier }
    )
  }

  tags = merge(var.tags,
    {
      "automation:component-id"     = "rds-aurora-postgres",
      "automation:component-url"    = "https://registry.terraform.io/modules/truemark/database/aws/latest/submodules/aurora-postgres",
      "automation:component-vendor" = "TrueMark",
      "backup:policy"               = var.backup_policy,
  })
}

resource "aws_db_parameter_group" "db" {
  count       = var.create && var.db_parameter_group_name == null ? 1 : 0
  name        = var.name
  family      = var.family
  description = "Parameter group for ${var.name}"
  dynamic "parameter" {
    for_each = var.db_parameters
    content {
      name         = parameter.value.name
      value        = parameter.value.value
      apply_method = parameter.value.apply_method
    }
  }
  tags = merge(local.tags, var.db_parameter_group_tags)
}

resource "aws_rds_cluster_parameter_group" "db" {
  count       = var.create && var.rds_cluster_parameter_group_name == null ? 1 : 0
  name        = var.name
  family      = var.family
  description = "Cluster parameter group for ${var.name}"
  dynamic "parameter" {
    for_each = var.rds_cluster_parameters
    content {
      name         = parameter.value.name
      value        = parameter.value.value
      apply_method = parameter.value.apply_method
    }
  }
  tags = merge(local.tags, var.rds_cluster_parameter_group_tags)
}

module "db" {
  # https://registry.terraform.io/modules/terraform-aws-modules/rds-aurora/aws/latest                                          
  source  = "terraform-aws-modules/rds-aurora/aws"
  version = "10.2.0"

  apply_immediately                             = var.apply_immediately
  allow_major_version_upgrade                   = var.allow_major_version_upgrade
  backup_retention_period                       = var.backup_retention_period
  cluster_parameter_group_name                  = var.rds_cluster_parameter_group_name == null ? one(aws_rds_cluster_parameter_group.db[*].name) : var.rds_cluster_parameter_group_name
  cluster_performance_insights_enabled          = var.performance_insights_enabled
  cluster_performance_insights_kms_key_id       = var.performance_insights_kms_key_id
  cluster_performance_insights_retention_period = var.performance_insights_retention_period
  cluster_tags                                  = var.cluster_tags
  copy_tags_to_snapshot                         = var.copy_tags_to_snapshot
  create                                        = var.create
  create_db_subnet_group                        = var.create_db_subnet_group
  create_security_group                         = var.create_security_group
  database_name                                 = var.database_name
  # Only used for an existing group, so that upgrading does not rename the generated one.
  db_subnet_group_name            = var.create_db_subnet_group ? null : trimspace(var.db_subnet_group_name)
  deletion_protection             = var.deletion_protection
  enabled_cloudwatch_logs_exports = ["postgresql"]
  engine                          = "aurora-postgresql"
  engine_mode                     = "provisioned"
  engine_version                  = var.engine_version
  instances                       = local.instances
  kms_key_id                      = var.kms_key_id
  manage_master_user_password     = var.manage_master_user_password
  master_password_wo              = var.manage_master_user_password ? null : local.master_password
  master_password_wo_version      = var.manage_master_user_password ? null : var.master_password_version
  master_user_secret_kms_key_id   = var.master_user_secret_kms_key_id
  master_username                 = var.master_username
  name                            = var.name
  preferred_backup_window         = var.preferred_backup_window
  preferred_maintenance_window    = var.preferred_maintenance_window
  security_group_tags             = var.security_group_tags
  security_group_description      = var.security_group_description
  skip_final_snapshot             = var.skip_final_snapshot
  snapshot_identifier             = var.snapshot_identifier
  storage_encrypted               = true
  subnets                         = var.subnets
  tags                            = local.tags
  vpc_id                          = var.vpc_id
  vpc_security_group_ids          = var.vpc_security_group_ids
}

resource "aws_security_group_rule" "ingress" {
  count             = var.create && var.create_security_group ? 1 : 0
  type              = "ingress"
  from_port         = 5432
  to_port           = 5432
  protocol          = "tcp"
  cidr_blocks       = var.ingress_cidrs
  security_group_id = module.db.security_group_id
}

resource "aws_security_group_rule" "egress" {
  count             = var.create && var.create_security_group ? 1 : 0
  type              = "egress"
  from_port         = 0
  to_port           = 0
  protocol          = "-1"
  cidr_blocks       = var.egress_cidrs
  security_group_id = module.db.security_group_id
}

resource "aws_security_group_rule" "custom" {
  for_each                 = { for k, rule in var.security_group_rules : k => rule if var.create && var.create_security_group }
  type                     = try(each.value.type, "ingress")
  from_port                = try(each.value.from_port, 5432)
  to_port                  = try(each.value.to_port, 5432)
  protocol                 = try(each.value.protocol, "tcp")
  description              = try(each.value.description, null)
  cidr_blocks              = try(each.value.cidr_blocks, null)
  ipv6_cidr_blocks         = try(each.value.ipv6_cidr_blocks, null)
  prefix_list_ids          = try(each.value.prefix_list_ids, null)
  source_security_group_id = try(each.value.source_security_group_id, null)
  security_group_id        = module.db.security_group_id
}

resource "aws_ram_resource_share" "db" {
  count                     = var.create && var.share ? 1 : 0
  name                      = "${var.name}-rds"
  allow_external_principals = false
  tags                      = merge(local.tags, var.share_tags)
}

resource "aws_secretsmanager_secret" "db" {
  count       = var.create && !var.manage_master_user_password ? 1 : 0
  name_prefix = var.master_password_secret_name_prefix == null ? "database/${var.name}/master-" : var.master_password_secret_name_prefix
  description = "Master password for ${var.name}"
  tags        = merge(local.tags, var.password_secret_tags)

}

# In version 10.x of the terraform-aws-modules/rds-aurora/aws module, the cluster_master_password output was removed (breaking change from v9.x).
resource "aws_secretsmanager_secret_version" "db" {
  count     = var.create && !var.manage_master_user_password ? 1 : 0
  secret_id = aws_secretsmanager_secret.db[count.index].id
  secret_string = jsonencode({
    host     = module.db.cluster_endpoint
    port     = module.db.cluster_port
    dbname   = module.db.cluster_database_name
    username = module.db.cluster_master_username
    password = local.master_password
  })

}

# TODO We should be using our truemark/rds-secret/aws module
resource "random_password" "master_password" {
  length      = var.master_password_length
  special     = var.master_password_special
  min_upper   = var.master_password_min_upper
  min_lower   = var.master_password_min_lower
  min_numeric = var.master_password_min_numeric
}

module "proxy" {
  count                 = var.create && var.create_proxy ? 1 : 0
  source                = "../rds-proxy"
  create_proxy          = var.create_proxy
  name                  = var.name
  secret_arns           = concat([var.manage_master_user_password ? module.db.cluster_master_user_secret[0].secret_arn : aws_secretsmanager_secret.db[0].arn], var.proxy_secret_arns)
  subnets               = var.subnets
  vpc_id                = var.vpc_id
  allowed_cidr_blocks   = var.ingress_cidrs
  debug_logging         = var.proxy_debug_logging
  idle_client_timeout   = var.proxy_idle_client_timeout
  require_tls           = var.proxy_require_tls
  engine_family         = "POSTGRESQL"
  iam_auth              = var.proxy_iam_auth
  db_cluster_identifier = module.db.cluster_id
  rds_security_group_id = var.create_security_group ? module.db.security_group_id : try(var.vpc_security_group_ids[0], null)

  create_rds_ingress_rule = var.create_security_group
}
