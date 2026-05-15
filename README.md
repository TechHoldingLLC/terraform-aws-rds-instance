# terraform-aws-rds-instance

Terraform module to create and manage an AWS RDS DB Instance with support for parameter groups, subnet groups, enhanced monitoring, CloudWatch log exports, and optional read replica.

## Requirements

| Name | Version |
|------|---------|
| terraform | >= 1.3.0 |
| aws | >= 5.0.0 |

## Providers

| Name | Version |
|------|---------|
| aws | >= 5.0.0 |

## Modules

No modules.

## Resources

| Name | Type |
|------|------|
| [aws_db_instance.rds](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/db_instance) | resource |
| [aws_db_instance.replica](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/db_instance) | resource |
| [aws_db_subnet_group.rds](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/db_subnet_group) | resource |
| [aws_db_parameter_group.rds](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/db_parameter_group) | resource |
| [aws_cloudwatch_log_group.rds](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/cloudwatch_log_group) | resource |
| [aws_iam_role.rds_monitoring](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/iam_role) | resource |
| [aws_iam_role_policy_attachment.rds_monitoring_attachment](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/iam_role_policy_attachment) | resource |
| [aws_iam_policy_document.rds_monitoring_trust_policy](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/iam_policy_document) | data source |
| [aws_availability_zones.available](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/availability_zones) | data source |
| [aws_kms_key.rds](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/kms_key) | data source |
| [aws_partition.current](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/partition) | data source |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| allocated\_storage | Allocated storage in GiB | `number` | `20` | no |
| apply\_immediately | Apply changes immediately instead of waiting for the maintenance window | `bool` | `false` | no |
| auto\_minor\_version\_upgrade | Enable automatic minor version upgrades | `bool` | `false` | no |
| backup\_retention\_period | Number of days to retain automated backups (0 disables backups) | `number` | `7` | no |
| backup\_window | Preferred daily backup window in UTC (HH:MM-HH:MM) | `string` | `"03:00-04:00"` | no |
| ca\_cert\_identifier | CA certificate identifier for the RDS instance SSL | `string` | `"rds-ca-rsa2048-g1"` | no |
| cloudwatch\_log\_group\_retention\_in\_days | Retention period in days for CloudWatch log groups | `number` | `30` | no |
| create\_read\_replica | Whether to create a read replica for the RDS instance | `bool` | `false` | no |
| db\_name | Name of the initial database | `string` | `null` | no |
| db\_subnet\_group\_name | Name of an existing DB subnet group (leave empty to create one) | `string` | `""` | no |
| deletion\_protection | Enable deletion protection | `bool` | `true` | no |
| enabled\_cloudwatch\_logs\_exports | List of log types to export to CloudWatch (audit, error, general, slowquery, postgresql, upgrade) | `list(string)` | `[]` | no |
| engine | Database engine (e.g. mysql, postgres, mariadb) | `string` | n/a | yes |
| engine\_version | Database engine version | `string` | n/a | yes |
| identifier | Unique identifier for the RDS instance | `string` | n/a | yes |
| instance\_class | RDS instance class (e.g. db.t3.micro) | `string` | `"db.t3.micro"` | no |
| kms\_key\_id | KMS key alias or ARN for storage encryption. Defaults to the AWS-managed RDS key (alias/aws/rds) | `string` | `null` | no |
| maintenance\_window | Preferred weekly maintenance window (ddd:HH:MM-ddd:HH:MM) | `string` | `"sun:05:00-sun:06:00"` | no |
| max\_allocated\_storage | Maximum storage in GiB for autoscaling. Set to 0 to disable autoscaling | `number` | `0` | no |
| monitoring\_interval | Enhanced Monitoring interval in seconds (0, 1, 5, 10, 15, 30, 60). 0 disables it | `number` | `0` | no |
| multi\_az | Enable Multi-AZ deployment | `bool` | `false` | no |
| parameter\_group\_family | DB parameter group family (e.g. mysql8.0, postgres15). Required when parameters are set | `string` | n/a | yes |
| parameters | List of DB parameters to apply | `list(object({ name = string, value = string, apply_method = optional(string, "immediate") }))` | `[]` | no |
| password | Master password for the DB instance | `string` | n/a | yes |
| publicly\_accessible | Make the RDS instance publicly accessible | `bool` | `false` | no |
| read\_replica\_availability\_zone | Availability zone for the read replica. If not set, AWS will choose | `string` | `null` | no |
| read\_replica\_identifier | Identifier for the read replica instance. Defaults to `{identifier}-replica` | `string` | `""` | no |
| read\_replica\_instance\_class | Instance class for the read replica. Defaults to the primary instance class | `string` | `""` | no |
| security\_group\_ids | List of security group IDs to associate with the RDS instance | `list(string)` | `[]` | no |
| skip\_final\_snapshot | Skip final snapshot on deletion | `bool` | `false` | no |
| storage\_encrypted | Enable storage encryption | `bool` | `true` | no |
| storage\_type | Storage type: gp2, gp3, io1, or standard | `string` | `"gp3"` | no |
| subnet\_ids | List of subnet IDs for the DB subnet group. Required (min 2, different AZs) when `db_subnet_group_name` is not set | `list(string)` | `[]` | no |
| username | Master username for the DB instance | `string` | n/a | yes |

## Outputs

| Name | Description |
|------|-------------|
| id | RDS instance identifier |
| arn | RDS instance ARN |
| resource\_id | RDS resource ID (DbiResourceId) |
| endpoint | RDS instance connection endpoint (address:port) |
| address | RDS instance hostname |
| port | RDS instance port |
| db\_name | Name of the initial database |
| username | Master username |
| availability\_zone | Availability zone of the RDS instance |
| replica\_id | Read replica instance identifier (null if not created) |
| replica\_endpoint | Read replica connection endpoint (null if not created) |
| replica\_address | Read replica hostname (null if not created) |
| replica\_availability\_zone | Availability zone of the read replica (null if not created) |

## Usage

See [example.md](example.md) for all usage scenarios.

## License

Apache 2 Licensed. See [LICENSE](https://github.com/TechHoldingLLC/terraform-aws-rds-instance/blob/main/LICENSE) for full details.
