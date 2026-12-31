# Terraform Series

A hands-on series that goes from a single resource block to a Kubernetes cluster on AWS. Terraform is an infrastructure as code (IaC) tool: you describe infrastructure in `.tf` files, preview the changes, and apply them.

## Highlights

✅ **Created EC2 instances with Terraform**, along with VPC and security groups

✅ **Understood Terraform state** and how it tracks real infrastructure

✅ **Solved state conflicts** using a remote backend (S3 with DynamoDB locking)

✅ **Built multi-environment infrastructure** (dev, staging and prod) with a custom module

✅ **Used Terraform workspaces with GitHub branches** for multi-environment deployment

✅ **Reused Terraform Registry modules** instead of writing everything from scratch

✅ **Created a Kubernetes cluster project** on Amazon EKS

## Projects at a glance

| # | Project | What I built |
| --- | --- | --- |
| 01 | [Terraform Basics](./01_terraform_basics/) | First provider and resource block (one EC2 instance) |
| 02 | [First Automation](./02_first_terraform_automation/) | A local file created with the `local` provider |
| 03 | [Terraform Lifecycle](./03_terraform_lifecycle/) | Notes on `fmt`, `validate`, `init`, `plan` and `apply` |
| 04 | [EC2 Provisioning](./04_aws_ec2_provisioning/) | Key pair, default VPC, security group and EC2 instance |
| 05 | [Variables and Outputs](./05_variables_outputs/) | A reusable EC2 setup with inputs and outputs |
| 06 | [Scripts and Conditionals](./06_scripts_conditional_expre/) | Nginx installed at boot with `user_data` |
| 07 | [Remote Backend](./07_remote_backend/) | Shared state in S3 with DynamoDB locking |
| 08 | [Workspaces](./08_terraform_workspace/) | One configuration, separate state per environment |
| 09 | [Registry Modules](./09_terraform_modules/) | VPC, security group, key pair and EC2 from public modules |
| 10 | [Multi-Stage Project](./10_terraform_multi_stage_project/) | Dev, staging and prod built from my own module |
| 11 | [EKS Cluster](./11_k8s_cluster_using_terraform_project/) | A Kubernetes cluster on Amazon EKS |

## Architecture of the two main projects

### 10: Multi-stage environments from one custom module

The root configuration calls my `infra_app` module three times, once each for dev, staging and prod. Its state is kept in S3 and locked through DynamoDB.

```mermaid
flowchart TB
    root["Root configuration<br/>main.tf"]
    subgraph backend["Remote backend"]
        state[("S3 bucket<br/>Terraform state")]
        lock[("DynamoDB table<br/>state lock")]
    end
    subgraph module["Custom module: infra_app"]
        direction LR
        dev["dev<br/>2 x t3.micro"]
        staging["staging<br/>1 x t3.micro"]
        prod["prod<br/>3 x t3.micro"]
    end
    root --> backend
    root --> dev
    root --> staging
    root --> prod
    module --> each["Each environment also gets its own<br/>key pair, security group,<br/>S3 bucket and DynamoDB table"]
```

The EC2 instances run in the default VPC and install Nginx at boot.

### 11: Amazon EKS cluster

```mermaid
flowchart TB
    user(["kubectl"]) -->|public endpoint| cp["EKS control plane<br/>managed by AWS"]
    internet(("Internet")) <--> igw["Internet gateway"]
    subgraph vpc["VPC 10.0.0.0/16, us-east-1a and us-east-1b"]
        subgraph public["Public subnets"]
            nat["Single NAT gateway"]
        end
        subgraph private["Private subnets"]
            nodes["Managed node group<br/>2 to 3 x t3.medium Spot"]
        end
        subgraph intra["Intra subnets, no internet route"]
            eni["Control plane network interfaces"]
        end
    end
    igw <--> nat
    nodes -->|outbound traffic| nat
    cp --- eni
    eni --- nodes
```

## Problems I solved with each project

- **01–03: Manual setup is slow and easy to get wrong.**
  - Solved by describing infrastructure as code and previewing every change before applying it.
- **04: Creating a server by hand takes many separate steps.**
  - Solved by defining the key pair, network access and instance together.
- **05: Hardcoded values make code hard to reuse.**
  - Solved with variables for inputs and outputs for results such as IP addresses.
- **06: A new server still needs software installed.**
  - Solved with a startup script that installs Nginx automatically.
- **07: State on one laptop can be lost or overwritten.**
  - Solved with state stored in S3 and locked through DynamoDB.
- **08: Copying code for each environment causes drift.**
  - Solved with workspaces that share code but keep state separate.
- **09: Writing networking from scratch is repetitive.**
  - Solved by using maintained modules from the Terraform Registry.
- **10: Dev, staging and prod need the same design at different sizes.**
  - Solved with a custom module called once per environment.
- **11: Running Kubernetes yourself is complex.**
  - Solved with a managed EKS control plane and an autoscaling-ready node group.

## Bugs I found and fixed

### Setup errors

- **Problem:** The EC2 instance in 01 had no AMI.
  - **Solved:** Added a lookup for the latest Ubuntu 24.04 AMI.
- **Problem:** Hardcoded AMI IDs are tied to one region.
  - **Solved:** Used the same lookup in 04–08.
- **Problem:** Code expected `id_rsa.pub`, but the machine had `id_ed25519.pub`.
  - **Solved:** Added a `public_key_path` variable.

### Broken references

- **Problem:** Security group rules in 04 pointed to a group that did not exist.
  - **Solved:** Pointed them to the right group.
- **Problem:** `user_data` in 06–08 pointed to a missing script.
  - **Solved:** Pointed it to the Nginx script in each lesson.
- **Problem:** Outputs in 05–09 did not match the resources they read.
  - **Solved:** Matched them to single instances, `count` or module outputs.
- **Problem:** The key pair was created but never attached in 05–08.
  - **Solved:** Added `key_name` to the instances.

### State and environments

- **Problem:** The DynamoDB billing mode had an extra space, and the lock table name did not match.
  - **Solved:** Corrected both in 07–09.
- **Problem:** Lessons 07–09 shared one state file and could destroy each other's resources.
  - **Solved:** Gave each lesson its own state key.
- **Problem:** Resource names clashed between workspaces in 08.
  - **Solved:** Added the workspace name to the key pair and security group.

### Compatibility

- **Problem:** Windows line endings break shell scripts on Linux.
  - **Solved:** Added `.gitattributes` to keep `.sh` files in LF.
- **Problem:** Modules in 09 and 11 needed a newer AWS provider and newer input names.
  - **Solved:** Upgraded the provider and updated the module settings.
- **Problem:** The EKS configuration in 11 had syntax errors, an invalid VPC range and mismatched regions.
  - **Solved:** Fixed the structure, network values and region.

## Getting started

You need Terraform, an AWS account with credentials configured, and an SSH key pair. From a project directory, run:

```bash
terraform init
terraform validate
terraform plan
terraform apply
```

For 07–10, read the project's backend or README notes first.

> **Cost:** AWS resources bill while they exist, especially NAT gateways and EKS. Run `terraform destroy` when you are done.
