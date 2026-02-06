data "databricks_node_type" "with_gpu" {
  for_each = { for k, v in (var.databricks_cluster_map): v.cluster_name => v }
  local_disk  = each.value.local_disk
  min_cores   = each.value.min_cores
  gb_per_core = each.value.gb_per_core
  min_gpus    = each.value.min_gpus
}

data "databricks_spark_version" "gpu_ml" {
  for_each = { for k, v in (var.databricks_cluster_map): v.cluster_name => v }
  gpu = each.value.gpu
  ml  = each.value.ml
}

resource "databricks_cluster" "research" {
 for_each = { for k, v in (var.databricks_cluster_map): v.cluster_name => v }
  cluster_name            = each.value.cluster_name
  spark_version           = data.databricks_spark_version.gpu_ml[each.value.cluster_name].id
  node_type_id            = data.databricks_node_type.with_gpu[each.value.cluster_name].id
  autotermination_minutes = each.value.autotermination_minutes
  autoscale {
    min_workers = each.value.min_workers
    max_workers = each.value.max_workers
  }
}


