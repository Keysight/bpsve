data "cloudinit_config" "init_cli" {
	gzip = false
	base64_encode = false
	part {
		content_type = "text/cloud-config"
		content = templatefile("cloud-init.yml", {
			Agent1Eth0PrivateIpAddress = local.Agent1Eth0PrivateIpAddress
			AppAdminUserName = local.AppAdminUserName
			File1Content = local.File1Content
			File1Name = local.File1Name
			File2Content = local.File2Content
			File2Name = local.File2Name
			File3Content = local.File3Content
			File3Name = local.File3Name
			File4Content = local.File4Content
			File4Name = local.File4Name
			UserName = local.AppUserName
		})
	}
}

data "google_client_config" "current" {}

data "google_compute_machine_types" "Agent" {
	filter = "name = ${local.AgentMachineType}"
	zone = data.google_client_config.current.zone
}

data "google_compute_machine_types" "App" {
	filter = "name = ${local.AppMachineType}"
	zone = data.google_client_config.current.zone
}

data "google_compute_subnetwork" "Private1Subnet" {
	name = local.Private1SubnetName
}

data "google_compute_network" "Private1VpcNetwork" {
	name = local.Private1VpcNetworkName
}

data "google_compute_subnetwork" "Private2Subnet" {
	name = local.Private2SubnetName
}

data "google_compute_network" "Private2VpcNetwork" {
	name = local.Private2VpcNetworkName
}

data "google_compute_subnetwork" "PublicSubnet" {
	name = local.PublicSubnetName
}

data "google_compute_network" "PublicVpcNetwork" {
	name = local.PublicVpcNetworkName
}
