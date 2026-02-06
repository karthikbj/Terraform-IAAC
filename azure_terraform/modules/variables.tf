variable "environment_prefix" {}
variable "tenant" {}
variable "location"{}
variable "global_config" {
  description = "The global cnfiguration settings"
  type        = any
}

variable "stack_config" {
  description = "stack configuration:  prefix and environment"
  type        = any
}
variable "tags" {
  type = map(string)

  default = {
    source = "terraform"
  }
}


######################## Storage Account ###################
variable "azurerm_storage_account" {
  description = "Multiple azurerm_storage_account create"
  type        = map
  default     = {
    storage1= {
      name                          = "izcddevstorage"
      resource_group_name           = "ncird-ndsp-devops"
      location                      = "eastus2"
      account_tier                  = "Standard"
      account_kind                  = "StorageV2"
      account_replication_type      = "LRS"
      min_tls_version               = "TLS1_0"
      enable_https_traffic_only     = true
      enable_advanced_threat_protection = true 
      is_hns_enabled                =true
      network_rules_default_action  = "Deny"
      tags= {
          Approver            = "IZDL"
          center              = "CDC_Dallas"
          program             = "IZDL_Peraton"
          tenant              = "Izdl_cloudgovenence"
          env                 = "Prod"
          poc                 = "tmi5"
        }
    }

  }
}

#################### Data Lake #########################
variable "azurerm_storage_data_lake" {
  description = "Multiple azurerm_storage_account create"
  type        = map
  default     = {
    storage1= {
      datalakename                  = "izdldatalake"
      storagename                   = "izdlproddatalakestorage"
      resource_group_name           = "ncird-ndsp-devops"
      location                      = "eastus2"
      account_tier                  = "Standard"
      account_kind                  = "StorageV2"
      account_replication_type      = "LRS"
      min_tls_version               = "TLS1_0"
      enable_https_traffic_only     = true
      enable_advanced_threat_protection = true 
      is_hns_enabled                =true
      tags= {
          Approver            = "IZDL"
          center              = "CDC_Dallas"
          program             = "IZDL_Peraton"
          tenant              = "Izdl_cloudgovenence"
          env                 = "Prod"
          poc                 = "tmi5"
        }      
    }

  }
}
variable "primary_blob_endpoint" {
  type=string
  default="https://obhdpproduseastgovt.blob.core.windows.net/sqlserverlogs"
}
variable "primary_access_key" {
  type=string
  default="lk2pKhCXB4LR0FVKC68UbFH+CNBKn7y3USvbIIoipS0ex5QmVa7GpV+MTKI48UcsZztIk6kxgj3ikvIuWZMeBg=="
}

############## Storage container ######
variable "azurerm_storage_container" {
  description = "multiple azurerm_storage_account create"
  type = map
  default={
    ADLSstoragecontainer1={
    resource_group_name        = "ncird-ndsp-devops"
    name                       = "izdladlsstoragecontainer"
    storagename                = "izdlproddatalakestorage"
    container_access_type      = "blob"
    },
    storagecontainer1={
    resource_group_name        = "ncird-ndsp-devops"
    name                       = "izcddevstoragecontainer"
    storagename                = "izcddevstorage"
    container_access_type      = "blob"
    }
  }
}

############# Keyvault ################
variable "keyvault" {
  description = "keyvault"
  type        = map
  default     = {
    izdl-prod-kv = {
      name ="izdl-prod-kv"
      location="eastus2" 
      resource_group_name ="ncird-ndsp-devops"
      purge_protection_enabled =false
      soft_delete_retention_days =7
      sku_name = "standard"
      tags= {
          Approver            = "IZDL"
          Business            = "Shared Services"
          Business_Unit       = "Security"
          Data_Classification = "Internal Only"
          Environment         = "Prod"
          Location            = "eastus2"
          Organization        = "CDC"
          Owner               = "IZDL"
          Project             = "IZDL"
          Team                = "IZDL"
      }   
    }
  }
}

variable "keyvaultaccesspolicy" {
  description = "Multiple keyvaultaccesspolicy create"
  type        = map
  default     = {
    tmi5 = {
      object_id    = "73e72fb2-636f-4704-9234-39834a5d7cc0"
      keyvaultname    = "izdl-prod-kv"
      key_permissions =  ["Get","List","Update","Create","Import","Delete"]
      secret_permissions = [ "Get","List","Set","Delete",]
      certificate_permissions =  ["Create","Delete","DeleteIssuers","Get","GetIssuers","Import","ListIssuers"]    
    },
    wyw7 = {
      object_id    = "3d6d8dd3-1106-4ff8-9326-fa783d42bfd1"
      keyvaultname    = "izdl-prod-kv"
      key_permissions =  ["Get","List","Update","Create","Import","Delete"]
      secret_permissions = [ "Get","List","Set","Delete",]
      certificate_permissions =  ["Create","Delete","DeleteIssuers","Get","GetIssuers","Import","ListIssuers"] 
    }
  }
}

variable "azurerm_key_vault_secret" {
  description = "multiple azurerm_key_vault_secret create"
   default     = {
    val1= {
      keyvaultname                     = "izdl-prod-kv"
      keyvaultresource_group_name      = "ncird-ndsp-devops"
      secretname                       = "izdlpass"
      secretvalue                      = "izdl@prod!"
    }
  }
}
variable "azurerm_key_vault_key" {
  description = "multiple azurerm_key_vault_key create"
   default     = {
    val1= {
      keyvaultname                     = "izdl-prod-kv"
      keyvaultresource_group_name      = "ncird-ndsp-devops"
      keyvaultkeyname                  = "izdlkvprod"
      keyvaultkey_type                 = "RSA"
      keyvaultkey_size                 = 2048
      keyvaultkey_opts                 = [ "decrypt", "encrypt", "sign","unwrapKey"]
    }
  }
}

############### Data Factory #########################

variable "azurerm_data_factory" {
  description = "Multiple azurerm_data_factory"
  type        = map
  default     = {
    factory1= {
          name        = "ndspadfprodeastus2"
          location    = "eastus2"
          resource_group_name = "ncird-ndsp-devops"
          # gitaccount_name  = "IZDL"
          # gitbranch_name  = "master"
          # git_url  = "https://github.XXXX.com"
          # gitrepository_name  = "NAMEOFREPO"
          # gitroot_folder  = "/"
          
    }
  }
}

variable "azurerm_user_assigned_identity" {
  description = "azurerm_user_assigned_identity"
  type        = map
  default     = {
    azurerm_user_assigned_identity1= {
     name                                  = "ndspuserassignedidentity"
     location                              = "EastUS2"
     resource_group_name                    = "ncird-ndsp-devops"

    }
  }
}

variable "aad_admin_group_object_ids" {
  description = "aad_admin_group_object_ids"
  type        = map
  default     = {
    azurerm_user_assigned_identity1= {
     name                                  = "ndspuser"
     location                              = "EastUS2"
     resource_group_name                    = "ncird-ndsp-devops"
          
    }
  }
}



###################### SQL Server ###################

variable "azure_sqlserver_input" {

  type =map
  default = {
    sqlserver1={ 
    resource_group_name="ncird-ndsp-devops"
    location="eastus2"
    sqlserver_name="izdlprodsqlserver"
    sqlversion="12.0"
    administrator_login="izdlprodmysqladmin"
    administrator_login_password="ProdO@Bh1ClinR3!"

    }
  }
}




################# Databricks Worksspace ####################
variable "azurerm_databricks_workspace_map" {
    type = map
    default={
      databricksworkspace1={
        name = "izdlproddatabricks"
        location="eastus2"
		    resource_group_name ="ncird-ndsp-devops"
        sku="standard" 
        tags= {
          Approver            = "IZDL"
          center              = "CDC_Dallas"
          program             = "IZDL_Peraton"
          tenant              = "Izdl_cloudgovenence"
          env                 = "Prod"
          poc                 = "tmi5"
        }       
      }
    }
}

variable "cluster_name_map" {
    type = map
    default={
      databrickscluster={
        cluster_name = "izdlcluster"
        autotermination_minutes = "20"
        min_workers = "1"
        max_workers = "50"
        gpu= true
        ml= true
        local_disk= true
        min_cores= "1"
        gb_per_core = "1"
        min_gpus = "1"      
      }
    }
}
  

