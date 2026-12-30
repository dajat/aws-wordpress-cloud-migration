# AWS WordPress Hosting and Infrastructure Automation

**AWS · EC2 · Terraform · Ansible · Ubuntu 24.04 · Apache · PHP · MariaDB · WordPress**

This project provisions an Ubuntu EC2 host with Terraform and uses Ansible to configure the web server, MariaDB database, and WordPress application. The infrastructure and application setup are separate steps so each can be validated independently.

## Scope and architecture

Terraform provisions one EC2 instance. The VPC, subnet, security group, and EC2 key pair must already exist in the selected AWS region; this repository does not create or destroy those network resources.

Ansible configures Apache, PHP, MariaDB, and WordPress on the instance. For this learning lab, MariaDB runs on the same EC2 host as WordPress. This is a single-server demonstration, not a highly available or production architecture. A production design should use a managed database such as Amazon RDS, private networking, HTTPS, backups, patching, and a recovery plan.

The EC2 instance defaults to no public IPv4 address. Use Systems Manager Session Manager or a private management host for Ansible access. If you temporarily enable a public IP for a lab, restrict SSH ingress to your own IP and do not expose the database port.

## Prerequisites

- Terraform 1.5 or later.
- AWS CLI credentials configured through an AWS profile, environment, or IAM role.
- An existing VPC subnet, security group, and EC2 key pair.
- Ansible installed on the management host.
- Python 3 and SSH access to the EC2 instance.
- The `ansible.mariadb` collection and PyMySQL support for the MariaDB tasks.

## 1. Provision the EC2 host

Copy the example variables and replace the placeholder values:

```bash
cp terraform.tfvars.example terraform.tfvars
terraform init
terraform fmt -recursive
terraform validate
terraform plan
terraform apply
```

The module resolves the current Ubuntu 24.04 LTS AMI through Canonical's public SSM parameter. It requires IMDSv2 and encrypts the gp3 root volume.

Review the plan before applying. EC2 resources can incur charges. When finished with the lab, run `terraform destroy` after confirming that the resources are no longer needed.

## 2. Install the Ansible collection

Install the pinned MariaDB collection declared in the requirements file:

```bash
ansible-galaxy collection install -r ansible/requirements.yml
```

The playbook uses `ansible.mariadb` for MariaDB database and user management. The older `community.mysql` collection has been renamed/deprecated; new MariaDB automation should use the `ansible.mariadb` collection. See the [Ansible MariaDB collection documentation](https://docs.ansible.com/projects/ansible/latest/collections/ansible/mariadb/).

## 3. Create and encrypt the database credentials

Copy the example vault variables:

```bash
mkdir -p ansible/group_vars/all
cp ansible/group_vars/all/wordpress_vault.yml.example ansible/group_vars/all/wordpress_vault.yml
```

Replace the database password and WordPress authentication keys with unique random values. One way to generate a value is:

```bash
openssl rand -base64 48
```

Encrypt the local file before running the playbook:

```bash
ansible-vault encrypt ansible/group_vars/all/wordpress_vault.yml
```

The real vault file is ignored by Git. Do not commit plaintext database credentials or an Ansible Vault password.

## 4. Generate the Ansible inventory

After Terraform has applied successfully, generate the inventory from the private IP output:

```bash
bash scripts/generate-inventory.sh
```

The script writes `ansible/inventory.ini`, which is ignored by Git. The example inventory is illustrative only.

Make sure your management host can reach the EC2 instance over the private network. Use your approved SSH key or agent-forwarding setup; do not copy private keys onto the server.

## 5. Configure Apache, PHP, MariaDB, and WordPress

Run the playbook from the repository root:

```bash
ansible-playbook -i ansible/inventory.ini ansible/wordpress.yml --ask-vault-pass
```

The playbook installs the required Ubuntu packages, starts and enables Apache and MariaDB, creates the WordPress database and least-privilege database user, downloads and extracts WordPress, deploys a protected `wp-config.php`, and enables the Apache virtual host and rewrite module.

The database password and WordPress authentication keys are loaded from the encrypted vault file. Tasks that handle the database password or WordPress configuration suppress sensitive output.

## 6. Verify the deployment

From a host that can reach the instance:

```bash
curl -I http://WORDPRESS_HOST
systemctl status apache2
systemctl status mariadb
```

A new WordPress installation may return a redirect to the installation wizard. That is an expected first-run response; complete the WordPress setup through a secured connection before using the site.

## Security and production limitations

- The database is on the same EC2 instance for this lab; use RDS for a production workload.
- The Apache virtual host listens on HTTP. Add TLS through an ALB/ACM or another managed certificate design before exposing the site publicly.
- Keep the instance private where possible. If a public IP is temporarily enabled, restrict SSH to a trusted source and allow HTTP/HTTPS only as required.
- Use unique credentials and keep the Ansible Vault file encrypted and outside source control.
- The WordPress download URL defaults to the official latest archive. For repeatable release deployments, set `wordpress_archive_url` to a version-specific WordPress archive.
- No AWS resources were deployed by this repository update. Run the Terraform and Ansible steps in your own AWS environment and record fresh validation evidence before describing the application as deployed.

## Repository layout

| Path | Purpose |
| --- | --- |
| `main.tf`, `module/ec2/` | Reusable EC2 infrastructure module |
| `terraform.tfvars.example` | Safe Terraform input template |
| `ansible/wordpress.yml` | Idempotent WordPress host configuration |
| `ansible/requirements.yml` | Pinned Ansible MariaDB collection |
| `ansible/templates/` | Apache and WordPress configuration templates |
| `ansible/group_vars/all/wordpress_vault.yml.example` | Placeholder-only vault variable template |
| `scripts/generate-inventory.sh` | Builds Ansible inventory from Terraform output |
| `screenshots/architecture.png` | Project architecture diagram |
