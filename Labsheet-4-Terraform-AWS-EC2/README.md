# Labsheet 4: Provision an AWS EC2 Instance Using Terraform

## Aim
Install and configure Terraform, then use Infrastructure as Code (IaC) to provision an AWS EC2 instance.

## Concepts
- **AWS:** Cloud platform that provides computing resources.
- **EC2:** Virtual computer/server provided by AWS.
- **Terraform:** Tool used to create and manage infrastructure using configuration files.
- **IaC:** Defining infrastructure using code instead of creating it manually.

**Workflow:** Terraform code → Terraform → AWS → EC2 instance

## Prerequisites
1. An AWS account.
2. AWS CLI installed.
3. Terraform installed.
4. JDK is not required for this experiment.
5. Windows PowerShell, Command Prompt, or a Unix-like terminal.

The lab uses AWS region **Asia Pacific (Mumbai), `ap-south-1`**.

## 1. Verify AWS CLI
```powershell
aws --version
```

## 2. Configure AWS credentials
Create an IAM access key for an IAM identity that has permission to manage the EC2 resources used in this lab. Do not use root-account access keys.

```powershell
aws configure
```

Enter the values when prompted:
- AWS Access Key ID: your IAM access key ID
- AWS Secret Access Key: your IAM secret access key
- Default region name: `ap-south-1`
- Default output format: `json`

Verify that the credentials work:
```powershell
aws sts get-caller-identity
```

**Security:** Never paste access keys into Terraform files, commit them to GitHub, or share them. The AWS CLI stores the credentials locally.

## 3. Install and verify Terraform
Install Terraform using the official HashiCorp instructions, then open a new terminal and run:

```powershell
terraform --version
```

## 4. Create the Terraform project
Open a terminal and run:

```powershell
mkdir terraform-aws-ec2
cd terraform-aws-ec2
```

Copy the files from this folder into the new project directory:
- `versions.tf`
- `main.tf`
- `outputs.tf`

The configuration selects the latest Amazon Linux 2023 x86_64 AMI available in the selected region. This avoids relying on a hard-coded AMI ID that may become unavailable or differ between regions.

## 5. Initialize Terraform
Run from the directory containing the Terraform files:

```powershell
terraform init
```

This downloads the required AWS provider.

## 6. Format and validate the configuration
```powershell
terraform fmt
terraform validate
```

Expected validation result:
```text
Success! The configuration is valid.
```

## 7. Preview the resources
```powershell
terraform plan
```

Review the plan. It should show that Terraform intends to create one EC2 instance.

## 8. Create the EC2 instance
```powershell
terraform apply
```

Review the plan and type `yes` when Terraform asks for confirmation.

## 9. Verify the instance
The terminal displays the instance ID and selected AMI ID. You can also open:

**AWS Management Console → EC2 → Instances**

Find the instance with the Name tag `Terraform-EC2`.

## 10. Destroy the resources after the lab
When you have finished and no longer need the instance, run:

```powershell
terraform destroy
```

Review the deletion plan and type `yes` to confirm. This prevents an EC2 instance from continuing to incur charges.

## Important notes
- Run Terraform commands in the folder containing the `.tf` files.
- Run AWS CLI commands in your terminal, not inside the Terraform console.
- The AWS identity configured locally must have permission to create and delete the required EC2 resources.
- AWS charges may apply. Free Tier eligibility and limits depend on the account and current AWS terms; check the AWS Billing page.
- This basic lab does not configure SSH access or open inbound network ports.

## Result
Terraform is installed and configured to use AWS credentials. The configuration initializes, validates, and plans successfully, provisions an EC2 virtual machine in the Mumbai region, and can destroy the resource when the lab is complete.
