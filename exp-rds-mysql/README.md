### MySQL

This module provisions an RDS MySQL-compatible Aurora cluster that aligns with current architectural and security benchmarks.

#### Variables

- **subnet-group**: Required. The ID of the subnet group where the RDS cluster will be provisioned.
- **service**: Required. Identifies the service utilizing the database.
- **env**: _Optional_. Defaults to "lab". Specifies the deployment environment.
- **engine-version**: Required. Determines the Aurora MySQL version to deploy.
- **database-name**: _Optional_. Sets the default database name. Defaults to "mysql-database".
- **master-user**: Required. Establishes the master (root) user's name.
- **security-group**: Required. The ID of the security group to link with the database cluster.
- **snapshot-mode**: _Optional_. Toggles database creation from an existing snapshot. Defaults to false.
- **snapshot-id**: _Required if **snapshot-mode** is true._ Specifies the snapshot ID for database creation. Irrelevant if **snapshot-mode** is false. Default: null.
- **instance-class**: _Optional_. The class of database instances to create. Defaults to db.t4g.medium.

The master password is generated and stored in Secrets Manager by AWS (`manage_master_user_password = true`), so the module takes no password input.

#### Outputs

- **cluster-id**: The unique identifier of the created RDS cluster.
