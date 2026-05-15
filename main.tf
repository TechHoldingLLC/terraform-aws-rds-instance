############
# main.tf #
###########

locals {
  db_subnet_group_name       = var.db_subnet_group_name != null ? var.db_subnet_group_name : aws_db_subnet_group.rds[0].name
  parameter_group_name       = var.parameter_group_name != null ? var.parameter_group_name : aws_db_parameter_group.rds[0].name
  parameter_group_identifier = startswith(coalesce(var.parameter_group_family, ""), "mysql") ? "${var.identifier}-${replace(var.engine_version, ".", "-")}" : "${var.identifier}-${var.engine_version}"
}

##################
## DB Subnet Group
##################

resource "aws_db_subnet_group" "rds" {
  count = var.db_subnet_group_name == null ? 1 : 0

  name        = var.identifier
  description = "Subnet group for RDS instance ${var.identifier}"
  subnet_ids  = var.subnet_ids

  tags = {
    Name = var.identifier
  }

  lifecycle {
    precondition {
      condition     = length(var.subnet_ids) >= 2
      error_message = "You must provide at least 2 subnet IDs in 'subnet_ids' when 'db_subnet_group_name' is not set."
    }
  }
}

####################
## DB Parameter Group
####################

resource "aws_db_parameter_group" "rds" {
  count = var.parameter_group_name == null ? 1 : 0

  name        = local.parameter_group_identifier
  family      = var.parameter_group_family
  description = "Parameter group for RDS instance"

  tags = {
    Name = local.parameter_group_identifier
  }

  dynamic "parameter" {
    for_each = var.parameters
    content {
      name         = parameter.value.name
      value        = parameter.value.value
      apply_method = parameter.value.apply_method
    }
  }

  lifecycle {
    create_before_destroy = true
    precondition {
      condition     = var.parameter_group_family != null
      error_message = "parameter_group_family must be set when parameter_group_name is not provided."
    }
  }
}

################
## RDS Instance
################

resource "aws_db_instance" "rds" {
  identifier = var.identifier

  # Engine
  engine                     = var.engine
  engine_version             = var.engine_version
  auto_minor_version_upgrade = var.auto_minor_version_upgrade
  ca_cert_identifier         = var.ca_cert_identifier

  # Instance
  instance_class = var.instance_class

  # Storage
  allocated_storage     = var.allocated_storage
  max_allocated_storage = var.max_allocated_storage > 0 ? var.max_allocated_storage : null
  storage_type          = var.storage_type
  storage_encrypted     = var.storage_encrypted
  kms_key_id            = data.aws_kms_key.rds.arn

  # Database
  db_name  = var.db_name
  username = var.username
  password = var.password

  # Network
  db_subnet_group_name   = local.db_subnet_group_name
  vpc_security_group_ids = var.security_group_ids
  publicly_accessible    = var.publicly_accessible
  availability_zone      = var.multi_az ? null : data.aws_availability_zones.available.names[0]
  multi_az               = var.multi_az

  # Groups
  parameter_group_name = local.parameter_group_name
  option_group_name    = var.option_group_name

  # Engine options
  timezone      = var.timezone
  license_model = var.license_model

  # Backup & Maintenance
  backup_retention_period   = var.backup_retention_period
  backup_window             = var.backup_window
  maintenance_window        = var.maintenance_window
  copy_tags_to_snapshot     = true
  skip_final_snapshot       = var.skip_final_snapshot
  final_snapshot_identifier = var.skip_final_snapshot ? null : var.final_snapshot_identifier
  deletion_protection       = var.deletion_protection
  apply_immediately         = var.apply_immediately

  # Monitoring
  monitoring_interval = var.monitoring_interval                                                 # In how many seconds RDS should push enhanced monitoring metrics to CloudWatch Logs (0 to disable)
  monitoring_role_arn = var.monitoring_interval > 0 ? aws_iam_role.rds_monitoring[0].arn : null # ARN of the IAM role that RDS will use to push enhanced monitoring metrics to CloudWatch Logs. Required if monitoring_interval > 0

  # CloudWatch Logs
  enabled_cloudwatch_logs_exports = var.enabled_cloudwatch_logs_exports

  tags = {
    Name = var.identifier
  }

  depends_on = [aws_cloudwatch_log_group.rds]
}

##################
## Read Replica
##################

resource "aws_db_instance" "replica" {
  count = var.create_read_replica ? 1 : 0

  identifier          = var.read_replica_identifier != null ? var.read_replica_identifier : "${var.identifier}-replica"
  instance_class      = var.read_replica_instance_class != null ? var.read_replica_instance_class : var.instance_class
  replicate_source_db = aws_db_instance.rds.identifier

  availability_zone      = var.read_replica_availability_zone
  vpc_security_group_ids = var.security_group_ids
  publicly_accessible    = var.publicly_accessible

  # Replicas cannot have automated backups
  backup_retention_period = 0
  skip_final_snapshot     = true

  auto_minor_version_upgrade = var.auto_minor_version_upgrade
  maintenance_window         = var.maintenance_window
  apply_immediately          = var.apply_immediately

  monitoring_interval = var.monitoring_interval
  monitoring_role_arn = var.monitoring_interval > 0 ? aws_iam_role.rds_monitoring[0].arn : null

  tags = {
    Name = var.identifier
  }
}

#######################
## CloudWatch Log Group
#######################

resource "aws_cloudwatch_log_group" "rds" {
  for_each = toset(var.enabled_cloudwatch_logs_exports)

  name              = "/aws/rds/instance/${var.identifier}/${each.key}"
  retention_in_days = var.cloudwatch_log_group_retention_in_days

  tags = {
    Name = var.identifier
  }
}
