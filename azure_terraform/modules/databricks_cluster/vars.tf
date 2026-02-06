variable "cluster_name_map" {
  description = "Multiple group name create"
  type = map(object({
    cluster_name        = string
    autotermination_minutes    = number
    min_workers = number
    max_workers =number
    gpu=bool
    ml=bool
    local_disk=bool
    min_cores=number
    gb_per_core =number
    min_gpus =number  
  }))
}

