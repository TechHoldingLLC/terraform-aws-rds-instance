# Examples

## Basic (create subnet group)

```hcl
module "rds" {
  source = "./rds"

  identifier             = "my-db"
  engine                 = "mysql"
  engine_version         = "8.0"
  parameter_group_family = "mysql8.0"
  instance_class         = "db.t3.micro"

  db_name  = "mydb"
  username = "admin"
  password = "supersecret"

  subnet_ids         = ["subnet-aaa", "subnet-bbb"]
  security_group_ids = ["sg-xxxxxxxx"]
}
```

## With existing subnet group

```hcl
module "rds" {
  source = "./rds"

  identifier             = "my-db"
  engine                 = "mysql"
  engine_version         = "8.0"
  parameter_group_family = "mysql8.0"

  username = "admin"
  password = "supersecret"

  db_subnet_group_name = "my-existing-subnet-group"
  security_group_ids   = ["sg-xxxxxxxx"]
}
```

## With read replica

```hcl
module "rds" {
  source = "./rds"

  identifier             = "my-db"
  engine                 = "mysql"
  engine_version         = "8.0"
  parameter_group_family = "mysql8.0"

  username = "admin"
  password = "supersecret"

  subnet_ids         = ["subnet-aaa", "subnet-bbb"]
  security_group_ids = ["sg-xxxxxxxx"]

  # Read replica
  create_read_replica            = true
  read_replica_identifier        = "my-db-replica"
  read_replica_instance_class    = "db.t3.micro"
  read_replica_availability_zone = "us-east-1b"
}
```

## With enhanced monitoring

```hcl
module "rds" {
  source = "./rds"

  identifier             = "my-db"
  engine                 = "mysql"
  engine_version         = "8.0"
  parameter_group_family = "mysql8.0"

  username = "admin"
  password = "supersecret"

  subnet_ids         = ["subnet-aaa", "subnet-bbb"]
  security_group_ids = ["sg-xxxxxxxx"]

  # Enhanced monitoring (interval in seconds: 1, 5, 10, 15, 30, 60)
  monitoring_interval = 60
}
```

## With CloudWatch log exports

```hcl
module "rds" {
  source = "./rds"

  identifier             = "my-db"
  engine                 = "mysql"
  engine_version         = "8.0"
  parameter_group_family = "mysql8.0"

  username = "admin"
  password = "supersecret"

  subnet_ids         = ["subnet-aaa", "subnet-bbb"]
  security_group_ids = ["sg-xxxxxxxx"]

  # Export logs to CloudWatch (mysql: audit, error, general, slowquery)
  enabled_cloudwatch_logs_exports        = ["error", "slowquery"]
  cloudwatch_log_group_retention_in_days = 90
}
```

## With custom parameters

```hcl
module "rds" {
  source = "./rds"

  identifier             = "my-db"
  engine                 = "mysql"
  engine_version         = "8.0"
  parameter_group_family = "mysql8.0"

  username = "admin"
  password = "supersecret"

  subnet_ids         = ["subnet-aaa", "subnet-bbb"]
  security_group_ids = ["sg-xxxxxxxx"]

  parameters = [
    {
      name  = "max_connections"
      value = "200"
    },
    {
      name         = "slow_query_log"
      value        = "1"
      apply_method = "immediate"
    }
  ]
}
```

## With storage autoscaling

```hcl
module "rds" {
  source = "./rds"

  identifier             = "my-db"
  engine                 = "mysql"
  engine_version         = "8.0"
  parameter_group_family = "mysql8.0"

  username = "admin"
  password = "supersecret"

  subnet_ids         = ["subnet-aaa", "subnet-bbb"]
  security_group_ids = ["sg-xxxxxxxx"]

  # Storage autoscaling (grows from allocated_storage up to max_allocated_storage)
  allocated_storage     = 20
  max_allocated_storage = 100
  storage_type          = "gp3"
}
```

## With Multi-AZ

```hcl
module "rds" {
  source = "./rds"

  identifier             = "my-db"
  engine                 = "mysql"
  engine_version         = "8.0"
  parameter_group_family = "mysql8.0"

  username = "admin"
  password = "supersecret"

  subnet_ids         = ["subnet-aaa", "subnet-bbb"]
  security_group_ids = ["sg-xxxxxxxx"]

  multi_az = true
}
```

## With custom KMS key

```hcl
module "rds" {
  source = "./rds"

  identifier             = "my-db"
  engine                 = "mysql"
  engine_version         = "8.0"
  parameter_group_family = "mysql8.0"

  username = "admin"
  password = "supersecret"

  subnet_ids         = ["subnet-aaa", "subnet-bbb"]
  security_group_ids = ["sg-xxxxxxxx"]

  storage_encrypted = true
  kms_key_id        = "alias/my-rds-key"
}
```

## PostgreSQL

```hcl
module "rds" {
  source = "./rds"

  identifier             = "my-postgres-db"
  engine                 = "postgres"
  engine_version         = "15"
  parameter_group_family = "postgres15"
  instance_class         = "db.t3.medium"

  db_name  = "mydb"
  username = "postgres"
  password = "supersecret"

  subnet_ids         = ["subnet-aaa", "subnet-bbb"]
  security_group_ids = ["sg-xxxxxxxx"]

  # PostgreSQL log exports
  enabled_cloudwatch_logs_exports = ["postgresql", "upgrade"]
}
```

## Production-ready

```hcl
module "rds" {
  source = "./rds"

  identifier             = "prod-db"
  engine                 = "mysql"
  engine_version         = "8.0"
  parameter_group_family = "mysql8.0"
  instance_class         = "db.r6g.large"

  db_name  = "appdb"
  username = "admin"
  password = var.db_password

  subnet_ids         = ["subnet-aaa", "subnet-bbb", "subnet-ccc"]
  security_group_ids = ["sg-xxxxxxxx"]

  # Storage
  allocated_storage     = 100
  max_allocated_storage = 500
  storage_type          = "gp3"
  storage_encrypted     = true
  kms_key_id            = "alias/prod-rds-key"

  # High availability
  multi_az           = true
  deletion_protection = true

  # Backup
  backup_retention_period = 14
  backup_window           = "02:00-03:00"
  maintenance_window      = "sun:04:00-sun:05:00"
  skip_final_snapshot     = false

  # Monitoring
  monitoring_interval = 60

  # Logs
  enabled_cloudwatch_logs_exports        = ["error", "slowquery"]
  cloudwatch_log_group_retention_in_days = 90

  # Custom parameters
  parameters = [
    {
      name  = "max_connections"
      value = "500"
    }
  ]

  # Read replica
  create_read_replica         = true
  read_replica_identifier     = "prod-db-replica"
  read_replica_instance_class = "db.r6g.large"
}
```
