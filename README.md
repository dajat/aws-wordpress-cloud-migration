# **AWS WordPress Cloud Migration**

## **Project Overview**

I built an AWS cloud environment to host a WordPress application while implementing Infrastructure as Code, network segmentation, Linux server administration, and database connectivity.

The project focused on deploying and configuring cloud infrastructure, troubleshooting technical issues, and validating application availability.

## **Business Problem**

An organization needs to host a web application in a cloud environment with controlled network access, repeatable infrastructure deployment, and reliable application-to-database connectivity.

## **Solution**

I used Terraform to provision an Ubuntu EC2 instance within an AWS VPC, configured the network infrastructure, and deployed WordPress using Apache and MySQL.

## **Technologies Used**

AWS

Terraform

EC2

VPC

Ubuntu

Apache

MySQL

PHP

WordPress

Linux

GitHub

## **Architecture**

**End User**

HTTP / SSH

**Internet Gateway**

**AWS VPC**

**Public Route Table**

0.0.0.0/0 → IGW

**Public Subnet**

10.0.16.0/24

**Security Group**

**Ubuntu EC2**

**Apache / PHP**

**WordPress**

**Local MySQL**

Port 3306

**Main Route Table**

**Private Subnet**

10.0.0.0/20Separate network segment

Architecture based on the previously documented lab configuration.

## **Implementation**

### **Step 1: Configure Terraform Infrastructure**

I created a reusable EC2 module and separated the root module from the child module. This allowed me to manage infrastructure configuration and input variables independently.

I validated the configuration using:

```bash
terraform init
terraform fmt -recursive
terraform validate
terraform plan
terraform apply
```

### **Step 2: Configure VPC Networking**

I configured the public subnet, Internet Gateway, route table associations, and security group rules to establish connectivity to the EC2 instance.

### **Step 3: Configure the Ubuntu Server**

I connected to the EC2 instance using SSH and configured the Linux environment to support the web application.

### **Step 4: Deploy WordPress**

I configured Apache, PHP, and WordPress to establish the application's web hosting environment.

### **Step 5: Configure MySQL**

I created a dedicated database user, configured database permissions, and updated the WordPress configuration to establish database connectivity while maintaining MySQL's strong password policy.

### **Step 6: Troubleshoot and Validate**

I used Linux commands and AWS networking configurations to investigate application and infrastructure connectivity issues.

```bash
nc -vz -w 5 PUBLIC_IP 22
curl -v --connect-timeout 10 http://PUBLIC_IP
systemctl status apache2
systemctl status mysql
```

## **Challenges and Resolutions**

| Challenge                           | Resolution                                                                |
| ----------------------------------- | ------------------------------------------------------------------------- |
| Overlapping subnet CIDR             | Selected a non-overlapping CIDR block                                     |
| Terraform module linking error      | Separated root and child modules                                          |
| Missing `key_name` argument         | Passed the required variable to the EC2 module                            |
| EC2 connection timeout              | Investigated route tables, subnet associations, and security groups       |
| WordPress database connection error | Investigated database credentials and configuration                       |
| MySQL error 1819                    | Used a password compliant with the security policy                        |
| MySQL errors 1396 and 1410          | Corrected the database account creation and permission assignment process |

## **Results**

- Successfully provisioned an Ubuntu EC2 instance using Terraform.
- Established SSH and HTTP connectivity during server-side testing.
- Validated Apache and WordPress responses.
- Received an HTTP `302` response redirecting to the WordPress installation wizard.
- Strengthened practical skills in infrastructure deployment, networking, database administration, and root cause analysis.

## **Key Takeaways**

This project demonstrated how infrastructure, networking, security, and application dependencies work together within AWS. It also reinforced the importance of reusable infrastructure, systematic troubleshooting, and validating each component before progressing to the next deployment stage.

# **4. GitHub profile README entry**

Add this alongside your other cloud engineering projects once the new repository is published.

| Project                       | Description                                                                                                                             | Technologies                                     |
| ----------------------------- | --------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------ |
| AWS WordPress Cloud Migration | Cloud infrastructure provisioning, network segmentation, application hosting, database configuration, and connectivity troubleshooting. | AWS, Terraform, Ubuntu, Apache, MySQL, WordPress |

# **5. Before uploading to GitHub**

Create a `.gitignore` file to prevent sensitive configuration files from being published.

```gitignore
.terraform/
*.tfstate
*.tfstate.*
*.tfvars
*.tfvars.json
*.pem
*.key
.env
wp-config.php
crash.log
```

Also redact passwords, AWS account details, and public IP addresses from your screenshots and video.

**Portfolio recommendation:** Position this as a cloud migration lab rather than claiming a full production migration. Your screenshots confirm infrastructure deployment and WordPress responding with an installation redirect, but they do not yet demonstrate the migration of an existing website's data or final external browser validation. Once I review your video, I can update the README to reflect exactly what you accomplished.