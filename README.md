# Ansible-Prod-Repo
Used to build PROD ready configurations using Ansible (Control node &amp; worker node set up) and Ansible playbooks

Ansible Control node & worker node set up diagram

<img width="704" height="407" alt="image" src="https://github.com/user-attachments/assets/41ebe5a0-e426-4b48-9459-f4122d8fb82d" />



<img width="902" height="443" alt="image" src="https://github.com/user-attachments/assets/9278a537-7e51-4591-8232-26e1d040f2ef" />


<img width="932" height="230" alt="image" src="https://github.com/user-attachments/assets/80125e42-47ff-46a9-b6f5-1649c5edce98" />


<img width="680" height="281" alt="image" src="https://github.com/user-attachments/assets/dc4dbc4f-ccd4-4090-9641-b1445e8528f4" />

Note: if we try to install automatically we don't get any config files by default in /etc/ansible, we need to create it.

mkdir -p /etc/ansible

==> In /etc/ansible/ folder === it should have 3 files (ansible.cfg, hosts, roles), we need to provide write permissions to hosts to edit and save.

sudo chmod 664 hosts

-rw-rw-r-- 1 root root 0 Dec 13 07:36 hosts
ubuntu@control-node-ubuntu:/etc/ansible$ sudo chown ubuntu hosts 
ubuntu@control-node-ubuntu:/etc/ansible$ ls -l
total 0
-rw-rw-r-- 1 ubuntu root 0 Dec 13 07:36 hosts

Note: 

1. if the file is giving read-only file change the permissions
2. Since we are performing and connecting through SSH keys we need to bring our PRIVATE KEY (since while connecting the control-node-ubuntu we have connected using public key so both public & private keys should be there to connect and work accordingly) to our CONTROL-NODE-UBUNTU server and provide a path 

NOTE: To generate example config file with all defaulted settings commented out:

ansible-config init --disabled > ansible.cfg


Note: 
1. Here **ansible_host** is a variable (local variable)
2. Here **ansible_python_interpretor** is a variable (global variable)

[servers]

worker-ubuntu ansible_host=54.67.147.221

worker-amazon ansible_host=3.101.27.16

worker-redhat ansible_host=18.145.133.147

worker-redhat ansible_user=ec2-user

worker-amazon ansible_user=ec2-user

worker-ubuntu ansible_user=ubuntu

[all:vars]    

ansible_python_interpretor=/usr/bin/python3

ansible_ssh_private_key_file=/home/ubuntu/keys/terraform-kp

# Here we can also give [servers:vars] or [all:vars] both are same

# NOTE: If we want we can directly create **hosts.ini** file and write all configurations and instead of creating a /etc/ansible path and writing inside it. Even the key-pair also we can create in home or any directory and provide the path in hosts.ini file

==> Command to check the connection between worker-nodes with hosts.ini = **ansible -i hosts.ini servers -m ping**

==> To run as root user = **ansible -i hosts.ini servers -m ping --become**

<img width="703" height="435" alt="image" src="https://github.com/user-attachments/assets/c10e9d19-21b6-47bf-8679-46385e15ab0c" />



<img width="950" height="392" alt="image" src="https://github.com/user-attachments/assets/d1930ff8-8044-4d02-ab67-6b4378fe1343" />

<img width="949" height="307" alt="image" src="https://github.com/user-attachments/assets/be64b6c4-6be5-4695-a48b-c021b5937279" />

# Like using above picture we can perform any ac-hoc commands and try to ping and execute on multiple worker-nodes and can write playbooks and execute it










