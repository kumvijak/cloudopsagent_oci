module "mcp_server" {
  source = "./modules/container_instance"

  compartment_id                  = var.compartment_ocid
  availability_domain             = var.availability_domain
  container_instance_display_name = "${var.display_name_prefix}-mcp-server-instance"
  container_image_url             = var.mcp_container_image_url
  container_display_name          = "${var.display_name_prefix}mcp-server-container"
  environment_variables = {
    TENANCY_OCID      = var.tenancy_ocid
    AGENT_ENDPOINT_ID = var.rag_agent_endpoint_id != null ? var.rag_agent_endpoint_id : "NONE"
  }
  shape            = var.shape
  ocpus            = var.ocpus
  memory_in_gbs    = var.memory_in_gbs
  subnet_id        = var.mcpsubnet_id
  assign_public_ip = var.mcpassign_public_ip
}

module "agent_application" {
  source = "./modules/container_instance"

  compartment_id                  = var.compartment_ocid
  availability_domain             = var.availability_domain
  container_instance_display_name = "${var.display_name_prefix}-agent-app-instance"
  container_image_url             = var.app_container_image_url
  container_display_name          = "${var.display_name_prefix}agent-app-container"
  environment_variables = {
    COMPARTMENT_ID     = var.compartment_ocid
    OCI_GENAI_ENDPOINT = var.oci_genai_endpoint
    MODEL_ID           = var.oci_genai_model_id
    MCP_SERVER_URL     = "http://${module.mcp_server.container_vnic_details[0].private_ip}:8080/mcp"
  }
  shape            = var.shape
  ocpus            = var.ocpus
  memory_in_gbs    = var.memory_in_gbs
  subnet_id        = var.appsubnet_id
  assign_public_ip = var.appassign_public_ip
}
