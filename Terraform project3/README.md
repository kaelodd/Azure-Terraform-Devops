# Azure Enterprise Platform - Terraform Modules + Azure DevOps

This repository provisions an enterprise-style Azure platform using reusable Terraform modules.

## What this deploys

- Resource Group
- Virtual Network and subnets
- Network Security Groups
- Linux Virtual Machine
- Windows Virtual Machine
- Azure Container Registry
- AKS Kubernetes Cluster
- Linux Web App for Containers
- Windows Web App
- Static Web App
- Two storage accounts
- Key Vault
- Log Analytics Workspace
- Application Insights
- Service Principal / Azure AD Application
- Role assignments
- Azure DevOps deployment pipelines

## Example randomized names

The default `dev.tfvars` uses easy-to-read random sample values:

| Resource | Example |
|---|---|
| Resource Group | `rg-nebula-4827-dev` |
| VNet | `vnet-orion-9152-dev` |
| Linux VM | `vm-linux-raven-4418` |
| Windows VM | `vm-win-falcon-9927` |
| ACR | `acrphoenix7318dev` |
| AKS | `aks-dragon-6241-dev` |
| Storage 1 | `stnova8142dev` |
| Storage 2 | `stcosmos5711dev` |
| Key Vault | `kv-orbit-3782-dev` |

## Repository layout

```text
.
├── environments/
│   ├── dev/
│   ├── test/
│   └── prod/
├── modules/
│   ├── resource-group/
│   ├── networking/
│   ├── identity/
│   ├── storage/
│   ├── acr/
│   ├── aks/
│   ├── linux-vm/
│   ├── windows-vm/
│   ├── linux-webapp/
│   ├── windows-webapp/
│   ├── static-webapp/
│   ├── keyvault/
│   └── monitoring/
├── pipelines/
│   ├── azure-pipelines-linux.yml
│   └── azure-pipelines-windows.yml
└── docs/
    └── architecture.png
```

## Deployment flow

1. Resource group is created.
2. Networking is created.
3. Identity, monitoring, storage, Key Vault, and ACR are created.
4. AKS is deployed into the AKS subnet.
5. ACR pull permission is assigned to AKS.
6. Linux and Windows VMs are deployed into separate subnets.
7. Linux Web App is deployed using a container image from ACR.
8. Windows Web App is deployed using a Windows App Service Plan.
9. Static Web App is deployed.
10. Diagnostic and observability resources are connected.

## Prerequisites

- Terraform 1.6+
- Azure CLI
- Azure subscription
- Azure DevOps project
- Azure DevOps service connection to Azure Resource Manager

## Local deployment

```bash
cd environments/dev
terraform init
terraform fmt -recursive
terraform validate
terraform plan -var-file="dev.tfvars"
terraform apply -var-file="dev.tfvars"
```

## Azure DevOps deployment

Use either:

```text
pipelines/azure-pipelines-linux.yml
pipelines/azure-pipelines-windows.yml
```

Set the following pipeline variables:

| Variable | Description |
|---|---|
| `azureServiceConnection` | Azure DevOps ARM service connection name |
| `terraformVersion` | Terraform version, for example `1.8.5` |
| `environmentName` | `dev`, `test`, or `prod` |

## Important notes

This is a real starter implementation, not an empty scaffold. You should still review and adjust:
- VM image SKUs
- AKS node sizes
- App Service Plan SKUs
- Storage replication
- RBAC scope
- Naming policy
- Private endpoints
- Production security rules
