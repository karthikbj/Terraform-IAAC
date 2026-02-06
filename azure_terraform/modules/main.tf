data "azurerm_subscription" "current" {}
data "azurerm_client_config" "current" {}
 
 locals {

  cdc_ip_addresses = [
    "168.183.0.0/16",
    "149.111.0.0/16"
  ]

  tags = { terraform = "true", environment = var.environment_prefix, tenant = var.tenant, askId = "CDC-027616" }
}


//********** Storage **********//
module "storage" {
  source  = "./modules/storage"
  azurerm_storage_account = var.azurerm_storage_account
  
}
//********** Storage container **********//
module "storage_container" {
  source  = "./modules/storage_container"
  azurerm_storage_container = var.azurerm_storage_container
  depends_on=[

    module.storage
  ]
  
}

//********** ADLS Storage **********//
module "StorageADLS" {
  source  = "./modules/StorageADLS"
  azurerm_storage_data_lake = var.azurerm_storage_data_lake
  
}

//*********** Keyvault **********//
module "keyvault" {
  source  = "./modules/keyvault"
  keyvault              = var.keyvault
  keyvaultaccesspolicy  = var.keyvaultaccesspolicy
}
module "key_vault_key" {
  source  = "./modules/key_vault_key"
  azurerm_key_vault_key              = var.azurerm_key_vault_key
  
}
module "key_vault_secret" {
  source  = "./modules/key_vault_secret"
  azurerm_key_vault_secret              = var.azurerm_key_vault_secret
}
// ****** ADF Pipeline *******//

module "datafactory" {
  source  = "./modules/datafactory"
  azurerm_data_factory =var.azurerm_data_factory 
}


########### Sqlserver #################
module "sqlserver" {
  source  = "./modules/sqlserver"
  primary_blob_endpoint           = var.primary_blob_endpoint
  primary_access_key              = var.primary_access_key
  azure_sqlserver_input           =var.azure_sqlserver_input
  tags                            = var.tags

}

########### Databricks Workspace #################
module "azurerm_databricks_workspace" {
    source = "./modules/databricks_workspace"
    azurerm_databricks_workspace_map=var.azurerm_databricks_workspace_map
}
# module "databricks_cluster" {
#     source = "./modules/databricks_cluster"
#     cluster_name_map=var.cluster_name_map 
# }

// ********* Reader Role Mapping ********* //

data "azuread_group" "IZDLStorage_reader" {
  display_name = "NCIRD_NDSP_DEV_R"
}

resource "azurerm_role_assignment" "IZDLStorage_reader" {
  scope                = "${data.azurerm_subscription.current.id}/resourceGroups/ncird-ndsp-devops/providers/Microsoft.Storage/storageAccounts/izcddevstorage"
  role_definition_name = "Reader"
  principal_id         = data.azuread_group.IZDLStorage_reader.object_id
}

data "azuread_group" "IZDLADLS_reader" {
  display_name = "NCIRD_NDSP_DEV_R"
}

resource "azurerm_role_assignment" "IZDLADLS_reader" {
  scope                = "${data.azurerm_subscription.current.id}/resourceGroups/ncird-ndsp-devops/providers/Microsoft.Storage/storageAccounts/izdlproddatalakestorage"
  role_definition_name = "Reader"
  principal_id         = data.azuread_group.IZDLADLS_reader.object_id
}

data "azuread_group" "IZDLKeyvault_reader" {
  display_name = "NCIRD_NDSP_DEV_R"
}

resource "azurerm_role_assignment" "IZDLKeyvault_reader" {
  scope                = "${data.azurerm_subscription.current.id}/resourceGroups/ncird-ndsp-devops/providers/Microsoft.KeyVault/vaults/izdl-prod-kv"
  role_definition_name = "Reader"
  principal_id         = data.azuread_group.IZDLKeyvault_reader.object_id
}

data "azuread_group" "IZDL_ADF_reader" {
  display_name = "NCIRD_NDSP_DEV_R"
}

resource "azurerm_role_assignment" "IZDL_ADF_reader" {
  scope                = "${data.azurerm_subscription.current.id}/resourceGroups/ncird-ndsp-devops/providers/Microsoft.DataFactory/factories/ndspadfprodeastus2"
  role_definition_name = "Reader"
  principal_id         = data.azuread_group.IZDL_ADF_reader.object_id
}
// ********* Contributor/Writer Role Mapping ********* //
data "azuread_group" "IZDLStorage_writer" {
  display_name = "NCIRD_NDSP_DEV_RW"
}

resource "azurerm_role_assignment" "IZDLStorage_writer" {
  scope                = "${data.azurerm_subscription.current.id}/resourceGroups/ncird-ndsp-devops/providers/Microsoft.Storage/storageAccounts/izcddevstorage"
  role_definition_name = "Contributor"
  principal_id         = data.azuread_group.IZDLStorage_writer.object_id
}