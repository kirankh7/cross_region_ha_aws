# RDS Module

Multi-AZ RDS module with cross-region read replica support.

## Inputs
| Name | Type | Description |
|------|------|-------------|
| instance_class | string | RDS instance type |
| engine | string | Database engine |
| environment | string | Environment name |

## Outputs
| Name | Description |
|------|-------------|
| endpoint | Primary RDS endpoint |
| replica_endpoint | Read replica endpoint |
