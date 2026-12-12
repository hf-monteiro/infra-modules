### Simple Directory Service Setup

This module provisions an AWS Directory Service directory (Simple AD, the provider's default type), suitable for integration with Amazon Workspaces and other AWS services that require directory services.

#### Configuration Variables

- **env**: (Required) Deployment environment name (e.g. `dev`, `prod`), used for tagging.
- **name**: (Required) Short (NetBIOS) name for the directory, e.g. `CORP`.
- **size**: (Optional) Size of the directory. AWS accepts `Small` and `Large`. The default, `small`, is rejected by AWS at apply time, so set this explicitly.
- **edition**: (Optional) Edition, which AWS only uses for Microsoft AD directories (`Standard` or `Enterprise`). Defaults to `standard`.
- **domain_name**: (Required) Sets the domain name for the directory.
- **password**: (Required) The administrator password for the directory.
- **vpc_id**: (Required) The VPC identifier where the directory will be deployed.
- **subnets**: (Required) List of subnet identifiers for the directory. **Important: Use private subnets only.**

#### Outputs

- **directory_id**: Identifier for the newly created directory.
- **directory_url**: Connection URL for accessing the directory.
