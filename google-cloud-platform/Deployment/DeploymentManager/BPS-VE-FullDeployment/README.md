## GCP Deployment Manager Templates for Keysight BPS-VE Use Cases

This directory contains Jinja-based templates and schema files for Google Cloud Deployment Manager. These templates automate the provisioning of Keysight BreakingPoint Virtual Edition (BPS-VE) environments on GCP, supporting both Demo and Add-On use cases.

---

### 🚀 Deployment

Starting with version **11.00**, BreakingPoint VE Virtual Controller and Virtual Blade are available on the Google Cloud Marketplace as one product (current release: **27.0.0**):

- [BreakingPoint Virtual Edition Google Cloud Marketplace](https://console.cloud.google.com/marketplace/product/keysight-public/keysight-breakingpoint-virtual-edition)

This marketplace product includes both Virtual Controller and Virtual Blade. 

---
### 🔧 Prerequisites

Before you begin, ensure you have the following:
- **GCP Account**: An active GCP account with appropriate permissions.
- **BreakingPoint VE License**: Ensure you have a valid license for BreakingPoint Virtual Edition.
---

### 📁 Templates Overview

#### 1. `GCP-1-Virtual-Blade-Demo-Use-Case.jinja`

**Purpose:**  
Deploys a standalone BreakingPoint Virtual Edition (BPS-VE) demo environment with a single Virtual Blade instance and a single Virtual Controller for testing and evaluation.

**Resources Created:**
- 1x  Virtual Blade
- 1x  Virtual Controller
- VPC networks (management and two test networks), subnets and firewall rules
- External IP addresses

**Main parameters (see `GCP-1-Virtual-Blade-Demo-Use-Case.jinja.schema` for the full list and defaults):**
- `GCP_REGION_NAME` / `GCP_ZONE_NAME`: region and zone of the deployment
- `GCP_MGMT_VPC_NETWORK_NAME`, `GCP_MGMT_SUBNET_NAME`, `GCP_MGMT_SUBNET_IP_RANGE`: management network
- `GCP_TEST1_*` / `GCP_TEST2_*`: the two test networks, subnets, subnet ranges and firewall rules
- `GCP_VCONTROLLER_INSTANCE_NAME`, `GCP_VCONTROLLER_MACHINE_TYPE`: Virtual Controller (default `n1-standard-4`)
- `GCP_VBLADE_INSTANCE_NAME`, `GCP_VBLADE_MACHINE_TYPE`: Virtual Blade (default `c2-standard-8`)
- `GCP_VBLADE_IFACE_ETH0/1/2_PRIVATE_IP_ADDRESS`: Virtual Blade interface addresses
- `GCP_OWNER_TAG`, `GCP_PROJECT_TAG`, `GCP_OPTIONS_TAG`: labels

**Images:** the images are set in the template and are public in the `keysight-public` project:
- `projects/keysight-public/global/images/keysight-breakingpoint-virtual-controller-27-0-22-3`
- `projects/keysight-public/global/images/keysight-breakingpoint-virtual-blade-27-0-22-3`

To list the images currently published:
```bash
gcloud compute images list --project=keysight-public --no-standard-images \
  --filter="name~keysight-breakingpoint" \
  --format="table(name,family,creationTimestamp.date(),status)" \
  --sort-by=~creationTimestamp
```

1. **Open Cloud Shell** in the Google Cloud Console.
2. **Upload the `.jinja` and `.jinja.schema` files** (or create them using `nano` or `vim`).
3. **Run the deployment command**:

```bash
gcloud deployment-manager deployments create GCP-1-Virtual-Blade-Demo-Use-Case --template GCP-1-Virtual-Blade-Demo-Use-Case.jinja
```

---

#### 2. `GCP-1-Virtual-Blade-Add-On-Use-Case.jinja`

**Purpose:**  
A type of deployment that takes advantage of an existing environment (e.g. an existing VPC, subnets, firewalls etc).

**Resources Created:**
- 1x  Virtual Blade
- 1x  Virtual Controller
- Firewall rules (if needed)
- Attaches to an existing VPC and subnets

**Main parameters (see `GCP-1-Virtual-Blade-Add-On-Use-Case.jinja.schema` for the full list and defaults):**
- `GCP_REGION_NAME` / `GCP_ZONE_NAME`: region and zone of the deployment
- `GCP_MGMT_VPC_NETWORK_NAME`, `GCP_MGMT_SUBNET_NAME`: existing management network
- `GCP_TEST1_*` / `GCP_TEST2_*`: existing test networks and subnets, and the firewall rules to create
- `GCP_VCONTROLLER_INSTANCE_NAME`, `GCP_VCONTROLLER_MACHINE_TYPE`: Virtual Controller (default `n1-standard-4`)
- `GCP_VBLADE_INSTANCE_NAME`, `GCP_VBLADE_MACHINE_TYPE`: Virtual Blade (default `c2-standard-8`)
- `GCP_VBLADE_IFACE_ETH0/1/2_PRIVATE_IP_ADDRESS`: Virtual Blade interface addresses
- `GCP_OWNER_TAG`, `GCP_PROJECT_TAG`, `GCP_OPTIONS_TAG`: labels

**Images:** same as for the Demo use case (`keysight-breakingpoint-virtual-{controller,blade}-27-0-22-3` in the `keysight-public` project).

1. **Open Cloud Shell** in the Google Cloud Console.
2. **Upload the `.jinja` and `.jinja.schema` files** (or create them using `nano` or `vim`).
3. **Run the deployment command**:

```bash
gcloud deployment-manager deployments create GCP-1-Virtual-Blade-Add-On-Use-Case --template GCP-1-Virtual-Blade-Add-On-Use-Case.jinja
```

---

### 📌 Notes

- Schema files are used for parameter validation and should not be deployed directly.