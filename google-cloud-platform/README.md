## <img src="https://upload.wikimedia.org/wikipedia/commons/thumb/5/51/Google_Cloud_logo.svg/1920px-Google_Cloud_logo.svg.png" alt="GCP Logo" width="150"/> Google Cloud Platform (GCP)

### 🔧 Configuration

This folder contains several BPS-VE .bpt configurations that can be used on their respective instance sizes. 
We have 4 different folders: 
- C2-STANDARD-4
- C2-STANDARD-8
- C2-STANDARD-16

### 🚀 Deployment

Starting with version **11.00**, BreakingPoint Virtual Edition Virtual Controller and Virtual Blade are available on the GCP Marketplace here (current release: **27.0.0**):

- [Keysight BreakingPoint Virtual Edition Marketplace](https://console.cloud.google.com/marketplace/product/keysight-public/keysight-breakingpoint-virtual-edition)

This product contains both the Virtual Controller and Virtual Blade as part of the product subscription.
---

#### 🔧 Prerequisites

Before you begin, ensure you have the following:
- **GCP Account**: An active GCP account with appropriate permissions.
- **GCP CLI**: Installed and configured with your credentials. Install GCP CLI
- **BreakingPoint VE License**: Ensure you have a valid license for BreakingPoint Virtual Edition.
---

### 📦 Deployment Manager Templates

Located in `google-cloud-platform/Deployment/DeploymentManager`, these JINJA templates are organized into:

  - **Demo Use Case**: Full deployment including networking, security groups, etc.
  - **Add-On Use Case**: Designed to integrate with existing infrastructure
---

#### 🧪 Example #1: Deploying a Demo Use Case Template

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

#### 🧷 Example #2: Deploying an Add-On Use Case Template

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
