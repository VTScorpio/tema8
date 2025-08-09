#!/bin/bash

# Verificam daca avem fisierul cu parola vault
if [ ! -f ".vault-pass.txt" ]; then
    echo "[Eroare] Lipseste fisierul .vault-pass.txt"
    exit 1
fi

# Criptam doar daca nu e deja criptat
if grep -q "\$ANSIBLE_VAULT;" secret-vars.yml; then
    echo "Fisierul secret-vars.yml este deja criptat. Continuam..."
else
    echo "Criptam secret-vars.yml ..."
    ansible-vault encrypt secret-vars.yml --vault-password-file .vault-pass.txt
fi

# Go playbook-ul
ansible-playbook user-playbook.yml -i inventory.ini --vault-password-file .vault-pass.txt
