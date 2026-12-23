# About BreakingPoint VE Azure ARM Templates
## Introduction
Welcome to the BreakingPoint VE repository for Keysight BreakingPoint VE ARM templates for deploying BreakingPoint VE with Azure portal.

To start using BreakingPoint VE's ARM templates, please refer the **README** files in each individual directory and decide on which template to start with from the below list. 

## Prerequisites
The prerequisites are:
- For existing VNET deployment, an existing VNET, two existing subnets in that VNET (one for test and one for Management) and existing security groups for BreakingPoint VE Virtual Controller and Virtual Blade.

### Specialized knowledge
Before you deploy this Custom ARM template, we recommend that you become familiar with the following Azure services:
- [Deploy resources from custom template](https://docs.microsoft.com/en-us/azure/azure-resource-manager/templates/deploy-portal#deploy-resources-from-custom-template)
- [ARM Template](https://docs.microsoft.com/en-us/azure/azure-resource-manager/templates/overview)
- [Azure Resource Groups](https://docs.microsoft.com/en-us/azure/azure-resource-manager/management/manage-resource-groups-portal)
- [Azure Virtual Network](https://docs.microsoft.com/en-us/azure/virtual-network/virtual-networks-overview)
- [Azure Virtual Machines](https://docs.microsoft.com/en-us/azure/virtual-machines/linux/quick-create-portal)

**Note:** If you are new to Azure, see [Getting Started with Azure](https://azure.microsoft.com/en-in/get-started/).


## Supported Instance Types
The ARM templates allow the following VM sizes for both the BreakingPoint VE Virtual Controller and Virtual Blade (the default is `Standard_E8s_v5`):
- `Standard_E8s_v5`
- `Standard_E16s_v5`

The `Gen2` templates (see below) require a VM size that supports Hyper-V Generation 2. You can check this with:
```bash
az vm list-skus --location eastus --size Standard_E8s_v5 \
  --query "[0].capabilities[?name=='HyperVGenerations'].value" -o tsv
```
The result should be `V1,V2`.

## <img src="https://upload.wikimedia.org/wikipedia/commons/a/a8/Microsoft_Azure_Logo.svg" alt="Azure Logo" width="150"/> Microsoft Azure

### Subscription Requirement

Before deploying BreakingPoint Virtual Edition, ensure that you have subscribed to the product in the Azure Marketplace. The product is available under the BreakingPoint Virtual Edition category. Subscribing to the product is a prerequisite for deployment.

---

### 🚀 Deployment

Starting with version **11.00**, BreakingPoint Virtual Edition Virtual Controller and Virtual Blade are available under the BreakingPoint Virtual Edition product in the Azure Marketplace. Current release: **27.0.0**.

This product contains both the Virtual Controller and Virtual Blade as part of the product subscription.

The images are referenced by the templates as follows:

| Item | Value |
|---|---|
| Publisher | `keysight-technologies-ixvm` |
| Offer | `keysight-breakingpoint-virtual-edition` |
| Virtual Blade SKU (Gen1 / Gen2) | `keysight-breakingpoint-ve-virtual-blade-27-0` / `keysight-breakingpoint-ve-virtual-blade-gen2-27-0` |
| Virtual Controller SKU (Gen1 / Gen2) | `keysight-breakingpoint-ve-virtual-controller-27-0` / `keysight-breakingpoint-ve-virtual-controller-gen2-27-0` |
| Image version | `27.0.4` |

To list the SKUs and versions currently published (for example from Azure Cloud Shell):
```bash
az vm image list-skus --location eastus \
  --publisher keysight-technologies-ixvm \
  --offer keysight-breakingpoint-virtual-edition \
  --query "[].name" -o tsv

az vm image list --all --location eastus \
  --publisher keysight-technologies-ixvm \
  --offer keysight-breakingpoint-virtual-edition \
  --sku keysight-breakingpoint-ve-virtual-blade-27-0 \
  --query "[].version" -o tsv
```

If the Marketplace terms were not accepted yet for your subscription:
```bash
az vm image terms accept --publisher keysight-technologies-ixvm \
  --offer keysight-breakingpoint-virtual-edition --plan <sku>
```

---

#### 🔧 Prerequisites

Before you begin, ensure you have the following:
- **Azure Account**: An active Azure account with appropriate permissions.
- **Azure CLI**: Installed and configured with your credentials.
- **BreakingPoint VE License**: Ensure you have a valid license for BreakingPoint Virtual Edition.

---

### 📦 Azure Resource Manager (ARM) templates

Located in `Deployment/AzureResourceManager/BPS-VE-FullDeployment`. They deploy the Virtual Controller and a Virtual Blade together and come in two use cases, each in a Gen1 and a Gen2 variant:

| Template | Use case |
|---|---|
| `AZURE-1-Virtual-Blade-Demo-Use-Case-ARM-Template.json` | Demo - deploys a full environment (VNet, subnets, security groups, etc.), Gen1 images |
| `AZURE-1-Virtual-Blade-Demo-Use-Case-Gen2-ARM-Template.json` | Demo, Gen2 images |
| `AZURE-1-Virtual-Blade-Add-On-Use-Case-ARM-Template.json` | Add-On - takes advantage of an existing environment (existing VNet, subnets, etc.), Gen1 images |
| `AZURE-1-Virtual-Blade-Add-On-Use-Case-Gen2-ARM-Template.json` | Add-On, Gen2 images |

The Gen1 and Gen2 templates are identical except for the image SKUs (`...-27-0` versus `...-gen2-27-0`).

The main parameters are `ImagePublisher`, `ImageOffer`, `BpsVirtualBladeImageSku`, `BpsVirtualBladeImageVersion`, `BpsVirtualControllerImageSku`, `BpsVirtualControllerImageVersion`, `BpsSystemControllerVmSize`, `BpsVirtualBladeVmSize`, `MgmtSecurityRuleSourceIpPrefix` and `AdminPassword` (no default; it must be provided). The Add-On template also takes the existing network (`VnetName`, `MgmtSubnetName`, `Test1SubnetName`, `Test2SubnetName`) and the Virtual Blade IP addresses.

Open the Cloud Shell under your Azure subscription and run:
```bash
az deployment group create --name <DEPLOYMENT-NAME> --resource-group <RESOURCE-GROUP-NAME> \
  --template-file AZURE-1-Virtual-Blade-Demo-Use-Case-ARM-Template.json \
  --parameters AdminPassword='<PASSWORD>'
```

### 📦 Terraform

Located in `Deployment/Terraform`, with `BPS-VE-FullDeployment` (Virtual Controller and Virtual Blade) and `BPS-VE-VirtualBladeOnly` (Virtual Blade only) variants. See the README in each folder.
