#!/bin/bash

ansible-playbook -i inventory.ini env-from-vault.yml --vault-password-file .vault-pass.txt