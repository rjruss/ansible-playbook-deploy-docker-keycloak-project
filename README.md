# Ansible playbook

This playbook project deploys the following github repo to my homelab which runs Alma, Ubuntu and Arch linux based test servers </br>
[Docker:  ansible-terraform-nginx-keycloak-gitea-postgres-stepca-docker](https://github.com/rjruss/ansible-terraform-nginx-keycloak-gitea-postgres-stepca-docker)

Ansible roled based setup of an Ansible playbook to match the install steps covered manually in this post </br>
Link to post explaining setup [Docker: Terraform/Ansible/Gitea/Nginx/Keycloak/StepCA](https://www.rjruss.info/2025/11/docker-setting-up-terraform-ansible.html).

Usage:

```
#Deploys base project
ansible-playbook -i inventories/production.ini playbooks/getting_there.yml
#Then build, run and then test per server 
ansible-playbook -i inventories/production.ini playbooks/docker_compose_build_keycloak_gitea_ansible_terraform.yml --limit=arch1
ansible-playbook -i inventories/production.ini playbooks/run_test_scripts.yml --limit=arch1
```
