# Azure Terraform + Azure DevOps Platform

Deploys two linked Azure stacks:

1. **Windows deployment**: resource group, VNet/subnets, storage accounts, ACR, Windows App Service, Static Web App, Windows VM, AKS, service principal.
2. **Linux deployment**: resource group, VNet/subnets, storage accounts, ACR, Linux container Web App, Static Web App, Linux VM, AKS, service principal.

Resources are linked as follows:

- AKS receives AcrPull over ACR.
- Linux container Web App pulls image from ACR.
- VMs are placed in VNet VM subnet.
- AKS is placed in AKS subnet.
- Storage accounts are created in same resource group/location.
- Service principal is granted Contributor on the resource group.

> Before production use, replace demo passwords, tighten NSG rules, use remote state, and prefer OIDC/workload identity over long-lived secrets.

## Required Azure DevOps variables

Create these pipeline variables or variable group values:

- `AZURE_SERVICE_CONNECTION`
- `ARM_SUBSCRIPTION_ID`
- `ARM_TENANT_ID`
- `TF_STATE_RESOURCE_GROUP`
- `TF_STATE_STORAGE_ACCOUNT`
- `TF_STATE_CONTAINER`

## Bootstrap remote state

Create the backend storage once:

```bash
az group create -n rg-tfstate -l westeurope
az storage account create -n <unique-tfstate-name> -g rg-tfstate -l westeurope --sku Standard_LRS
az storage container create --name tfstate --account-name <unique-tfstate-name>
```

## Local deployment

```bash
cd envs/linux
terraform init \
  -backend-config="resource_group_name=rg-tfstate" \
  -backend-config="storage_account_name=<unique-tfstate-name>" \
  -backend-config="container_name=tfstate" \
  -backend-config="key=linux.tfstate"
terraform apply -var-file=linux.tfvars

cd ../windows
terraform init \
  -backend-config="resource_group_name=rg-tfstate" \
  -backend-config="storage_account_name=<unique-tfstate-name>" \
  -backend-config="container_name=tfstate" \
  -backend-config="key=windows.tfstate"
terraform apply -var-file=windows.tfvars
```
