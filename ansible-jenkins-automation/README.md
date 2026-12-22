# Automated Server Configuration with Ansible and Jenkins

This repository contains an Ansible playbook that installs and enables NGINX on Debian/Ubuntu hosts, an example inventory and a Jenkins pipeline for syntax validation and a dry-run check.

## Requirements
- Ansible installed on the Jenkins agent
- SSH connectivity to a Linux host you own or are authorized to administer
- A least-privilege deployment identity

## Validate locally
```bash
ansible-playbook -i ansible/inventory.ini ansible/site.yml --syntax-check
ansible-playbook -i ansible/inventory.ini ansible/site.yml --check
```

Replace the commented inventory example with your authorized host before a real run. Configure SSH credentials securely in Jenkins; never commit private keys, passwords, tokens or production inventory data. The Jenkins pipeline validates and dry-runs the playbook; it does not claim a live server deployment.
