# Terraform Template: AWS RDS - MariaDB

A terraform template to host a mariadb in AWS.

- [Terraform Template: AWS RDS - MariaDB](#terraform-template-aws-rds---mariadb)
  - [Diagram](#diagram)
  - [Terraform Initialize](#terraform-initialize)
  - [RDS Importance](#rds-importance)
  - [Connect via bastion host](#connect-via-bastion-host)

---

## Diagram

![pic](./pic/diagram.gif)

---

## Terraform Initialize

```sh
# initialize with remote backend
terraform init -backend-config=state.config
```

---

## RDS Importance

- Steps:

  1. Define subnet group
     - Subnet group must cover at least subnets in 2 AZs.
  2. Define parameter group
     - Define the parameters for each database.
  3. Define security group
     - Limit incoming traffic as the bastion secure group.

- Subnet Group

![pic](./pic/subnet_group.png)

- Valid Engine Values:
  - https://docs.aws.amazon.com/AmazonRDS/latest/APIReference/API_CreateDBInstance.html
- Engine version:

  - https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/MariaDB.Concepts.VersionMgmt.html

---

## Connect via bastion host

```sh
# connect with bastion host
ssh -i pem_file ubuntu@bastion_ip

# connect rds instance
mysql -u root -h rds_address -p
```

![pic](./pic/connect.png)
