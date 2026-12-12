### EXAMPLE-DOC-DB

This Terraform module provisions a DocumentDB cluster along with its instances tailored for specific environments.

#### Variables

- **service**: Required. Identifies the service associated with the DocumentDB cluster.
- **env**: _Optional_. Specifies the environment for the cluster deployment. Defaults to "dev".
- **db_subnet_group_name**: Required. Name of an existing DB subnet group for the cluster.
- **engine-version**: Required. Determines the DocumentDB engine version.
- **azs**: _Optional_. Lists the availability zones for cluster deployment. Defaults to ["us-east-1a", "us-east-1b", "us-east-1c"].
- **master-user**: _Optional_. Names the master database user. Defaults to "docdb".
- **backup-period**: _Optional_. Sets the number of days for backup retention. Defaults to 7.
- **backup-window**: _Optional_. Schedules the backup window in UTC. Defaults to "00:00-03:00".
- **maintenance-window**: _Optional_. Schedules maintenance window in UTC. Defaults to "sun:03:00-sun:04:00".
- **security-groups**: Required. Specifies security groups for the cluster.
- **snapshot-mode**: _Optional_. Enables restoration from a snapshot. Defaults to false.
- **snapshot-id**: Required if **snapshot-mode** is true. Specifies the snapshot ID for restoration. Ineffective if snapshot-mode is false.
- **instance-class**: _Optional_. Chooses the instance class for cluster instances. Defaults to "db.t4g.medium".

#### Outputs

- **cluster-id**: Outputs the ID of the created DocumentDB cluster.

The master password is generated and stored in Secrets Manager by AWS (`manage_master_user_password = true`).

Requires Terraform >= 1.5 and the AWS provider >= 5.0.
