#!/bin/bash

curl -sSL https://storage.yandexcloud.net/yandexcloud-yc/install.sh | bash
source "/home/ubuntu/.bashrc"
echo "Enter -id  Clusters"
read ID
yc managed-kubernetes cluster get-credentials --id ID --external
kubectl cluster-info --kubeconfig /home/ubuntu/.kube/config