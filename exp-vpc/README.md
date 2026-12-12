### Example VPC

This Terraform module creates a VPC with one public and one private subnet per availability zone, an Internet Gateway, a single NAT gateway, and public and private route tables. The NAT gateway is placed in the `us-east-1a` public subnet, so the module only works in `us-east-1` without changes. With `k8s = true`, the subnets get the tags EKS uses for load balancer discovery.

#### Variables

- **env**: (Required) Specifies the environment for which the VPC is intended.
- **vpc-name**: (Required) The designated name for the newly created VPC.
- **vpc-cidr**: (Required) The CIDR block that the VPC will utilize.
- **public_subnet_numbers**: (Optional) A map of availability zones to subnet numbers; each subnet is `cidrsubnet(vpc-cidr, 4, number)`, so a /16 VPC gets /20 subnets. **_NOTE: Alteration of this mapping is rarely necessary except for deployments in regions beyond us-east-1._** Defaults to:

```
    "us-east-1a" = 1
    "us-east-1b" = 2
    "us-east-1c" = 3
```

- **private_subnet_numbers**: (Optional) Similar to `public_subnet_numbers`, this maps AZs to numbers for private subnet creation. **_NOTE: Typically remains unchanged unless deploying outside us-east-1._** Defaults to:


```
    "us-east-1a" = 4
    "us-east-1b" = 5
    "us-east-1c" = 6
```

- **k8s**: (Optional) Indicates whether the VPC will host a Kubernetes cluster. Default is false.
- **cluster-name**: (Optional; set it when k8s is true) Names the Kubernetes cluster to be established within this VPC. Non-applicable if k8s is false.

#### Outputs

- **public-subnets**: Map of availability zone to public subnet object; use `.id` for the ID.
- **private-subnets**: Map of availability zone to private subnet object.
- **vpc**: The VPC object; use `.id` for the ID.
- **public-route-table**: The public route table object.
- **private-route-table**: The private route table object.
