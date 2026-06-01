-AWS Bastion Host Lab with Terraform-
Overview
This project demonstrates the deployment of a Bastion Host architecture in AWS using Terraform Infrastructure as Code (IaC).
The environment consists of a public EC2 instance acting as a Bastion Host and a private EC2 instance located in a private subnet. Administrative access to the private instance is performed through the Bastion Host rather than exposing the private instance directly to the internet.

-Technologies Used-
AWS VPC
AWS EC2
AWS Security Groups
AWS Route Tables
AWS Internet Gateway
AWS NAT Gateway
Terraform
Linux
SSH
SCP

-Infrastructure Deployed-
Custom VPC
Public Subnet
Private Subnet
Internet Gateway
NAT Gateway
Public Route Table
Private Route Table
Public Security Group
Private Security Group
Public EC2 (Bastion Host)
Private EC2

-Validation Performed-
Verified Terraform deployment using plan and apply.
Confirmed public EC2 accessibility through SSH.
Confirmed private EC2 deployment without a public IP address.
Validated communication between the Bastion Host and the private EC2.
Troubleshot SSH authentication using Linux commands.
Transferred and secured the PEM key on the Bastion Host.
Successfully authenticated from the Bastion Host to the private EC2.

-Skills Demonstrated-
Infrastructure as Code (IaC)
AWS Networking
Public and Private Subnet Design
Bastion Host Architecture
Security Group Configuration
SSH Authentication
SCP File Transfers
Linux Administration
Infrastructure Troubleshooting

-Architecture-
Internet
|
Public EC2 (Bastion Host)
|
Private EC2
Future Enhancements
	• AWS Systems Manager (SSM)
	• CI/CD Pipeline Integration
	• Terraform Modules
	• IAM Least Privilege Controls
	• Infrastructure Security Scanning
