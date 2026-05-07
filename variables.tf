#################
# variables.tf #
#################

variable "allocated_storage" {
  description = "Allocated storage in GiB"
  type        = number
  default     = 20
}

variable "apply_immediately" {
  description = "Apply changes immediately instead of waiting for the maintenance window"
  type        = bool
  default     = false
}

variable "auto_minor_version_upgrade" {
  description = "Enable automatic minor version upgrades"
  type        = bool
  default     = false
}

variable "backup_retention_period" {
  description = "Number of days to retain automated backups (0 disables backups)"
  type        = number
  default     = 7
}

variable "backup_window" {
  description = "Preferred daily backup window in UTC (HH:MM-HH:MM)"
  type        = string
  default     = "03:00-04:00"
}

variable "ca_cert_identifier" {
  description = "CA certificate identifier for the RDS instance SSL"
  type        = string
  default     = "rds-ca-rsa2048-g1"
}

variable "cloudwatch_log_group_retention_in_days" {
  description = "Retention period in days for CloudWatch log groups"
  type        = number
  default     = 30
}

variable "db_name" {
  description = "Name of the initial database"
  type        = string
  default     = null
}

variable "db_subnet_group_name" {
  description = "Name of an existing DB subnet group (leave empty to create one)"
  type        = string
  default     = null
}

variable "deletion_protection" {
  description = "Enable deletion protection"
  type        = bool
  default     = true
}

variable "license_model" {
  description = "License model for the DB instance (license-included, bring-your-own-license, general-public-license). Required for Oracle and SQL Server"
  type        = string
  default     = null
}

variable "option_group_name" {
  description = "Name of an existing option group to associate with the DB instance"
  type        = string
  default     = null
}

variable "timezone" {
  description = "Time zone of the DB instance. Applicable for Microsoft SQL Server only"
  type        = string
  default     = null
}

variable "enabled_cloudwatch_logs_exports" {
  description = "List of log types to export to CloudWatch (audit, error, general, slowquery, postgresql, upgrade)"
  type        = list(string)
  default     = []
}

variable "engine" {
  description = "Database engine (e.g. mysql, postgres, mariadb)"
  type        = string
}

variable "engine_version" {
  description = "Database engine version"
  type        = string
}

variable "identifier" {
  description = "Unique identifier for the RDS instance"
  type        = string
}

variable "instance_class" {
  description = "RDS instance class (e.g. db.t3.micro)"
  type        = string
  default     = "db.t3.micro"
}

variable "kms_key_id" {
  description = "KMS key alias or ARN for storage encryption. Defaults to the AWS-managed RDS key (alias/aws/rds)"
  type        = string
  default     = null
}

variable "maintenance_window" {
  description = "Preferred weekly maintenance window (ddd:HH:MM-ddd:HH:MM)"
  type        = string
  default     = "sun:05:00-sun:06:00"
}

variable "max_allocated_storage" {
  description = "Maximum storage in GiB for autoscaling. Set to 0 to disable autoscaling"
  type        = number
  default     = 0
}

variable "monitoring_interval" {
  description = "Enhanced Monitoring interval in seconds (0, 1, 5, 10, 15, 30, 60). 0 disables it"
  type        = number
  default     = 0
}

variable "multi_az" {
  description = "Enable Multi-AZ deployment"
  type        = bool
  default     = false
}

variable "parameter_group_name" {
  description = "Name of an existing parameter group to use. If set, no parameter group will be created and parameter_group_family/parameters are ignored"
  type        = string
  default     = null
}

variable "parameter_group_family" {
  description = "DB parameter group family (e.g. mysql8.0, postgres15). Required when parameter_group_name is not set"
  type        = string
  default     = null
}

variable "parameters" {
  description = "List of DB parameters to apply"
  type = list(object({
    name         = string
    value        = string
    apply_method = optional(string, "immediate")
  }))
  default = []
}

variable "password" {
  description = "Master password for the DB instance"
  type        = string
  sensitive   = true
}

variable "publicly_accessible" {
  description = "Make the RDS instance publicly accessible"
  type        = bool
  default     = false
}

variable "security_group_ids" {
  description = "List of security group IDs to associate with the RDS instance"
  type        = list(string)
  default     = []
}

variable "skip_final_snapshot" {
  description = "Skip final snapshot on deletion"
  type        = bool
  default     = false
}

variable "final_snapshot_identifier" {
  description = "Name of the final snapshot when skip_final_snapshot is false"
  type        = string
  default     = null
}

variable "storage_encrypted" {
  description = "Enable storage encryption"
  type        = bool
  default     = true
}

variable "storage_type" {
  description = "Storage type: gp2, gp3, io1, or standard"
  type        = string
  default     = "gp3"
}

variable "subnet_ids" {
  description = "List of subnet IDs for the DB subnet group"
  type        = list(string)
  default     = []
}

variable "create_read_replica" {
  description = "Whether to create a read replica for the RDS instance"
  type        = bool
  default     = false
}

variable "read_replica_identifier" {
  description = "Identifier for the read replica instance"
  type        = string
  default     = null
}

variable "read_replica_instance_class" {
  description = "Instance class for the read replica. Defaults to the primary instance class"
  type        = string
  default     = null
}

variable "read_replica_availability_zone" {
  description = "Availability zone for the read replica. If not set, AWS will choose"
  type        = string
  default     = null
}

variable "username" {
  description = "Master username for the DB instance"
  type        = string
  sensitive   = true
}
