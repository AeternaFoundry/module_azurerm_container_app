variable "container_apps" {
  description = <<EOT
Map of container_apps, attributes below
Required:
    - container_app_environment_id
    - name
    - resource_group_name
    - revision_mode
    - template (block):
        - azure_queue_scale_rule (optional, block):
            - authentication (required, block):
                - secret_name (required)
                - trigger_parameter (required)
            - name (required)
            - queue_length (required)
            - queue_name (required)
        - container (required, block):
            - args (optional)
            - command (optional)
            - cpu (required)
            - env (optional, block):
                - name (required)
                - secret_name (optional)
                - value (optional)
            - image (required)
            - liveness_probe (optional, block):
                - failure_count_threshold (optional)
                - header (optional, block):
                    - name (required)
                    - value (required)
                - host (optional)
                - initial_delay (optional)
                - interval_seconds (optional)
                - path (optional)
                - port (required)
                - timeout (optional)
                - transport (required)
            - memory (required)
            - name (required)
            - readiness_probe (optional, block):
                - failure_count_threshold (optional)
                - header (optional, block):
                    - name (required)
                    - value (required)
                - host (optional)
                - initial_delay (optional)
                - interval_seconds (optional)
                - path (optional)
                - port (required)
                - success_count_threshold (optional)
                - timeout (optional)
                - transport (required)
            - startup_probe (optional, block):
                - failure_count_threshold (optional)
                - header (optional, block):
                    - name (required)
                    - value (required)
                - host (optional)
                - initial_delay (optional)
                - interval_seconds (optional)
                - path (optional)
                - port (required)
                - timeout (optional)
                - transport (required)
            - volume_mounts (optional, block):
                - name (required)
                - path (required)
                - sub_path (optional)
        - cooldown_period_in_seconds (optional)
        - custom_scale_rule (optional, block):
            - authentication (optional, block):
                - secret_name (required)
                - trigger_parameter (required)
            - custom_rule_type (required)
            - identity_id (optional)
            - metadata (required)
            - name (required)
        - http_scale_rule (optional, block):
            - authentication (optional, block):
                - secret_name (required)
                - trigger_parameter (optional)
            - concurrent_requests (required)
            - name (required)
        - init_container (optional, block):
            - args (optional)
            - command (optional)
            - cpu (optional)
            - env (optional, block):
                - name (required)
                - secret_name (optional)
                - value (optional)
            - image (required)
            - memory (optional)
            - name (required)
            - volume_mounts (optional, block):
                - name (required)
                - path (required)
                - sub_path (optional)
        - max_replicas (optional)
        - min_replicas (optional)
        - polling_interval_in_seconds (optional)
        - revision_suffix (optional)
        - tcp_scale_rule (optional, block):
            - authentication (optional, block):
                - secret_name (required)
                - trigger_parameter (optional)
            - concurrent_requests (required)
            - name (required)
        - termination_grace_period_seconds (optional)
        - volume (optional, block):
            - mount_options (optional)
            - name (required)
            - storage_name (optional)
            - storage_type (optional)
Optional:
    - max_inactive_revisions
    - tags
    - workload_profile_name
    - dapr (block):
        - app_id (required)
        - app_port (optional)
        - app_protocol (optional)
    - identity (block):
        - identity_ids (optional)
        - type (required)
    - ingress (block):
        - allow_insecure_connections (optional)
        - client_certificate_mode (optional)
        - cors (optional, block):
            - allow_credentials_enabled (optional)
            - allowed_headers (optional)
            - allowed_methods (optional)
            - allowed_origins (required)
            - exposed_headers (optional)
            - max_age_in_seconds (optional)
        - exposed_port (optional)
        - external_enabled (optional)
        - ip_security_restriction (optional, block):
            - action (required)
            - description (optional)
            - ip_address_range (required)
            - name (required)
        - target_port (required)
        - traffic_weight (required, block):
            - label (optional)
            - latest_revision (optional)
            - percentage (required)
            - revision_suffix (optional)
        - transport (optional)
    - registry (block):
        - identity (optional)
        - password_secret_name (optional)
        - server (required)
        - username (optional)
    - secret (block):
        - identity (optional)
        - key_vault_secret_id (optional)
        - name (required)
        - value (optional)
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    container_app_environment_id = string
    name                         = string
    resource_group_name          = string
    revision_mode                = string
    max_inactive_revisions       = optional(number)
    tags                         = optional(map(string))
    workload_profile_name        = optional(string)
    template = object({
      azure_queue_scale_rule = optional(list(object({
        authentication = list(object({
          secret_name       = string
          trigger_parameter = string
        }))
        name         = string
        queue_length = number
        queue_name   = string
      })))
      container = list(object({
        args    = optional(list(string))
        command = optional(list(string))
        cpu     = number
        env = optional(list(object({
          name        = string
          secret_name = optional(string)
          value       = optional(string)
        })))
        image = string
        liveness_probe = optional(list(object({
          failure_count_threshold = optional(number)
          header = optional(list(object({
            name  = string
            value = string
          })))
          host             = optional(string)
          initial_delay    = optional(number)
          interval_seconds = optional(number)
          path             = optional(string)
          port             = number
          timeout          = optional(number)
          transport        = string
        })))
        memory = string
        name   = string
        readiness_probe = optional(list(object({
          failure_count_threshold = optional(number)
          header = optional(list(object({
            name  = string
            value = string
          })))
          host                    = optional(string)
          initial_delay           = optional(number)
          interval_seconds        = optional(number)
          path                    = optional(string)
          port                    = number
          success_count_threshold = optional(number)
          timeout                 = optional(number)
          transport               = string
        })))
        startup_probe = optional(list(object({
          failure_count_threshold = optional(number)
          header = optional(list(object({
            name  = string
            value = string
          })))
          host             = optional(string)
          initial_delay    = optional(number)
          interval_seconds = optional(number)
          path             = optional(string)
          port             = number
          timeout          = optional(number)
          transport        = string
        })))
        volume_mounts = optional(list(object({
          name     = string
          path     = string
          sub_path = optional(string)
        })))
      }))
      cooldown_period_in_seconds = optional(number)
      custom_scale_rule = optional(list(object({
        authentication = optional(list(object({
          secret_name       = string
          trigger_parameter = string
        })))
        custom_rule_type = string
        identity_id      = optional(string)
        metadata         = map(string)
        name             = string
      })))
      http_scale_rule = optional(list(object({
        authentication = optional(list(object({
          secret_name       = string
          trigger_parameter = optional(string)
        })))
        concurrent_requests = string
        name                = string
      })))
      init_container = optional(list(object({
        args    = optional(list(string))
        command = optional(list(string))
        cpu     = optional(number)
        env = optional(list(object({
          name        = string
          secret_name = optional(string)
          value       = optional(string)
        })))
        image  = string
        memory = optional(string)
        name   = string
        volume_mounts = optional(list(object({
          name     = string
          path     = string
          sub_path = optional(string)
        })))
      })))
      max_replicas                = optional(number)
      min_replicas                = optional(number)
      polling_interval_in_seconds = optional(number)
      revision_suffix             = optional(string)
      tcp_scale_rule = optional(list(object({
        authentication = optional(list(object({
          secret_name       = string
          trigger_parameter = optional(string)
        })))
        concurrent_requests = string
        name                = string
      })))
      termination_grace_period_seconds = optional(number)
      volume = optional(list(object({
        mount_options = optional(string)
        name          = string
        storage_name  = optional(string)
        storage_type  = optional(string)
      })))
    })
    dapr = optional(object({
      app_id       = string
      app_port     = optional(number)
      app_protocol = optional(string)
    }))
    identity = optional(object({
      identity_ids = optional(set(string))
      type         = string
    }))
    ingress = optional(object({
      allow_insecure_connections = optional(bool)
      client_certificate_mode    = optional(string)
      cors = optional(object({
        allow_credentials_enabled = optional(bool)
        allowed_headers           = optional(list(string))
        allowed_methods           = optional(list(string))
        allowed_origins           = list(string)
        exposed_headers           = optional(list(string))
        max_age_in_seconds        = optional(number)
      }))
      exposed_port     = optional(number)
      external_enabled = optional(bool)
      ip_security_restriction = optional(list(object({
        action           = string
        description      = optional(string)
        ip_address_range = string
        name             = string
      })))
      target_port = number
      traffic_weight = list(object({
        label           = optional(string)
        latest_revision = optional(bool)
        percentage      = number
        revision_suffix = optional(string)
      }))
      transport = optional(string)
    }))
    registry = optional(list(object({
      identity             = optional(string)
      password_secret_name = optional(string)
      server               = string
      username             = optional(string)
    })))
    secret = optional(list(object({
      identity            = optional(string)
      key_vault_secret_id = optional(string)
      name                = string
      value               = optional(string)
    })))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.container_apps : (
        v.template.azure_queue_scale_rule == null || alltrue([for item in v.template.azure_queue_scale_rule : (length(item.authentication) >= 1)])
      )
    ])
    error_message = "Each authentication list must contain at least 1 items"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_apps : (
        length(v.template.container) >= 1
      )
    ])
    error_message = "Each container list must contain at least 1 items"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_apps : (
        v.ingress == null || (length(v.ingress.traffic_weight) >= 1)
      )
    ])
    error_message = "Each traffic_weight list must contain at least 1 items"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_apps : (
        (can(regex("^([a-z]\\z)|(^([a-z0-9])([a-z0-9-.]{0,30})([^A-Z\\W]))$", v.name))) && (!can(regex("--", v.name)))
      )
    ])
    error_message = "all of: must consist of lower case alphanumeric characters or '-', start with an alphabetic character, and end with an alphanumeric character. The length must not be more than 32 characters; must not contain '--'"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_apps : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_apps : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_apps : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_apps : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_apps : (
        can(regex("^(/[^/]+/[^/]+)+$", v.container_app_environment_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_apps : (
        alltrue([for item in v.template.container : (can(regex("^([a-z0-9]\\z)|(^([a-z0-9])([a-z0-9-.]{0,44})([^A-Z\\W])$)", item.name)))])
      )
    ])
    error_message = "[from validate.ContainerAppContainerName: must match ^([a-z0-9]\\z)|(^([a-z0-9])([a-z0-9-.]{0,44})([^A-Z\\W])$)]"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_apps : (
        alltrue([for item in v.template.container : (length(item.image) > 0)])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_apps : (
        alltrue([for item in v.template.container : (item.cpu >= 0.1)])
      )
    ])
    error_message = "must be at least 0.1"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_apps : (
        alltrue([for item in v.template.container : (length(item.memory) > 0)])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_apps : (
        alltrue([for item in v.template.container : (item.env == null || alltrue([for item in item.env : (length(item.name) > 0)]))])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_apps : (
        alltrue([for item in v.template.container : (item.liveness_probe == null || alltrue([for item in item.liveness_probe : (contains(["TCP", "HTTP", "HTTPS"], item.transport))]))])
      )
    ])
    error_message = "must be one of: \"TCP\", \"HTTP\", \"HTTPS\""
  }
  validation {
    condition = alltrue([
      for k, v in var.container_apps : (
        alltrue([for item in v.template.container : (item.liveness_probe == null || alltrue([for item in item.liveness_probe : (item.port >= 1 && item.port <= 65535)]))])
      )
    ])
    error_message = "must be between 1 and 65535"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_apps : (
        alltrue([for item in v.template.container : (item.liveness_probe == null || alltrue([for item in item.liveness_probe : (item.header == null || alltrue([for item in item.header : (length(item.name) > 0)]))]))])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_apps : (
        alltrue([for item in v.template.container : (item.liveness_probe == null || alltrue([for item in item.liveness_probe : (item.initial_delay == null || (item.initial_delay >= 0 && item.initial_delay <= 60))]))])
      )
    ])
    error_message = "must be between 0 and 60"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_apps : (
        alltrue([for item in v.template.container : (item.liveness_probe == null || alltrue([for item in item.liveness_probe : (item.interval_seconds == null || (item.interval_seconds >= 1 && item.interval_seconds <= 240))]))])
      )
    ])
    error_message = "must be between 1 and 240"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_apps : (
        alltrue([for item in v.template.container : (item.liveness_probe == null || alltrue([for item in item.liveness_probe : (item.timeout == null || (item.timeout >= 1 && item.timeout <= 240))]))])
      )
    ])
    error_message = "must be between 1 and 240"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_apps : (
        alltrue([for item in v.template.container : (item.liveness_probe == null || alltrue([for item in item.liveness_probe : (item.failure_count_threshold == null || (item.failure_count_threshold >= 1 && item.failure_count_threshold <= 30))]))])
      )
    ])
    error_message = "must be between 1 and 30"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_apps : (
        alltrue([for item in v.template.container : (item.readiness_probe == null || alltrue([for item in item.readiness_probe : (contains([for v in ["TCP", "HTTP", "HTTPS"] : lower(v)], lower(item.transport)))]))])
      )
    ])
    error_message = "must be one of: \"TCP\", \"HTTP\", \"HTTPS\""
  }
  validation {
    condition = alltrue([
      for k, v in var.container_apps : (
        alltrue([for item in v.template.container : (item.readiness_probe == null || alltrue([for item in item.readiness_probe : (item.port >= 1 && item.port <= 65535)]))])
      )
    ])
    error_message = "must be between 1 and 65535"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_apps : (
        alltrue([for item in v.template.container : (item.readiness_probe == null || alltrue([for item in item.readiness_probe : (item.header == null || alltrue([for item in item.header : (length(item.name) > 0)]))]))])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_apps : (
        alltrue([for item in v.template.container : (item.readiness_probe == null || alltrue([for item in item.readiness_probe : (item.initial_delay == null || (item.initial_delay >= 0 && item.initial_delay <= 60))]))])
      )
    ])
    error_message = "must be between 0 and 60"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_apps : (
        alltrue([for item in v.template.container : (item.readiness_probe == null || alltrue([for item in item.readiness_probe : (item.interval_seconds == null || (item.interval_seconds >= 1 && item.interval_seconds <= 240))]))])
      )
    ])
    error_message = "must be between 1 and 240"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_apps : (
        alltrue([for item in v.template.container : (item.readiness_probe == null || alltrue([for item in item.readiness_probe : (item.timeout == null || (item.timeout >= 1 && item.timeout <= 240))]))])
      )
    ])
    error_message = "must be between 1 and 240"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_apps : (
        alltrue([for item in v.template.container : (item.readiness_probe == null || alltrue([for item in item.readiness_probe : (item.failure_count_threshold == null || (item.failure_count_threshold >= 1 && item.failure_count_threshold <= 48))]))])
      )
    ])
    error_message = "must be between 1 and 48"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_apps : (
        alltrue([for item in v.template.container : (item.readiness_probe == null || alltrue([for item in item.readiness_probe : (item.success_count_threshold == null || (item.success_count_threshold >= 1 && item.success_count_threshold <= 10))]))])
      )
    ])
    error_message = "must be between 1 and 10"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_apps : (
        alltrue([for item in v.template.container : (item.startup_probe == null || alltrue([for item in item.startup_probe : (contains(["TCP", "HTTP", "HTTPS"], item.transport))]))])
      )
    ])
    error_message = "must be one of: \"TCP\", \"HTTP\", \"HTTPS\""
  }
  validation {
    condition = alltrue([
      for k, v in var.container_apps : (
        alltrue([for item in v.template.container : (item.startup_probe == null || alltrue([for item in item.startup_probe : (item.port >= 1 && item.port <= 65535)]))])
      )
    ])
    error_message = "must be between 1 and 65535"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_apps : (
        alltrue([for item in v.template.container : (item.startup_probe == null || alltrue([for item in item.startup_probe : (item.header == null || alltrue([for item in item.header : (length(item.name) > 0)]))]))])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_apps : (
        alltrue([for item in v.template.container : (item.startup_probe == null || alltrue([for item in item.startup_probe : (item.initial_delay == null || (item.initial_delay >= 0 && item.initial_delay <= 60))]))])
      )
    ])
    error_message = "must be between 0 and 60"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_apps : (
        alltrue([for item in v.template.container : (item.startup_probe == null || alltrue([for item in item.startup_probe : (item.interval_seconds == null || (item.interval_seconds >= 1 && item.interval_seconds <= 240))]))])
      )
    ])
    error_message = "must be between 1 and 240"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_apps : (
        alltrue([for item in v.template.container : (item.startup_probe == null || alltrue([for item in item.startup_probe : (item.timeout == null || (item.timeout >= 1 && item.timeout <= 240))]))])
      )
    ])
    error_message = "must be between 1 and 240"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_apps : (
        alltrue([for item in v.template.container : (item.startup_probe == null || alltrue([for item in item.startup_probe : (item.failure_count_threshold == null || (item.failure_count_threshold >= 1 && item.failure_count_threshold <= 240))]))])
      )
    ])
    error_message = "must be between 1 and 240"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_apps : (
        alltrue([for item in v.template.container : (item.volume_mounts == null || alltrue([for item in item.volume_mounts : (length(item.name) > 0)]))])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_apps : (
        alltrue([for item in v.template.container : (item.volume_mounts == null || alltrue([for item in item.volume_mounts : (length(item.path) > 0)]))])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_apps : (
        alltrue([for item in v.template.container : (item.volume_mounts == null || alltrue([for item in item.volume_mounts : (item.sub_path == null || (length(item.sub_path) > 0))]))])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_apps : (
        v.template.init_container == null || alltrue([for item in v.template.init_container : (can(regex("^([a-z0-9]\\z)|(^([a-z0-9])([a-z0-9-.]{0,44})([^A-Z\\W])$)", item.name)))])
      )
    ])
    error_message = "[from validate.ContainerAppContainerName: must match ^([a-z0-9]\\z)|(^([a-z0-9])([a-z0-9-.]{0,44})([^A-Z\\W])$)]"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_apps : (
        v.template.init_container == null || alltrue([for item in v.template.init_container : (length(item.image) > 0)])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_apps : (
        v.template.init_container == null || alltrue([for item in v.template.init_container : (item.cpu == null || (item.cpu >= 0.1))])
      )
    ])
    error_message = "must be at least 0.1"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_apps : (
        v.template.init_container == null || alltrue([for item in v.template.init_container : (item.memory == null || (length(item.memory) > 0))])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_apps : (
        v.template.init_container == null || alltrue([for item in v.template.init_container : (item.env == null || alltrue([for item in item.env : (length(item.name) > 0)]))])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_apps : (
        v.template.init_container == null || alltrue([for item in v.template.init_container : (item.volume_mounts == null || alltrue([for item in item.volume_mounts : (length(item.name) > 0)]))])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_apps : (
        v.template.init_container == null || alltrue([for item in v.template.init_container : (item.volume_mounts == null || alltrue([for item in item.volume_mounts : (length(item.path) > 0)]))])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_apps : (
        v.template.init_container == null || alltrue([for item in v.template.init_container : (item.volume_mounts == null || alltrue([for item in item.volume_mounts : (item.sub_path == null || (length(item.sub_path) > 0))]))])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_apps : (
        v.template.min_replicas == null || (v.template.min_replicas >= 0 && v.template.min_replicas <= 300)
      )
    ])
    error_message = "must be between 0 and 300"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_apps : (
        v.template.max_replicas == null || (v.template.max_replicas >= 1 && v.template.max_replicas <= 300)
      )
    ])
    error_message = "must be between 1 and 300"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_apps : (
        v.template.cooldown_period_in_seconds == null || (v.template.cooldown_period_in_seconds >= 1)
      )
    ])
    error_message = "must be at least 1"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_apps : (
        v.template.polling_interval_in_seconds == null || (v.template.polling_interval_in_seconds >= 1)
      )
    ])
    error_message = "must be at least 1"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_apps : (
        v.template.azure_queue_scale_rule == null || alltrue([for item in v.template.azure_queue_scale_rule : (length(item.name) > 0)])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_apps : (
        v.template.azure_queue_scale_rule == null || alltrue([for item in v.template.azure_queue_scale_rule : (item.queue_length >= 1)])
      )
    ])
    error_message = "must be at least 1"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_apps : (
        v.template.azure_queue_scale_rule == null || alltrue([for item in v.template.azure_queue_scale_rule : (length(item.queue_name) > 0)])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_apps : (
        v.template.azure_queue_scale_rule == null || alltrue([for item in v.template.azure_queue_scale_rule : (alltrue([for item in item.authentication : (length(item.trigger_parameter) > 0)]))])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_apps : (
        v.template.custom_scale_rule == null || alltrue([for item in v.template.custom_scale_rule : (length(item.name) != 1)])
      )
    ])
    error_message = "[from validate.LowerCaseAlphaNumericWithHyphensAndPeriods: invalid when len(value) == 1]"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_apps : (
        v.template.custom_scale_rule == null || alltrue([for item in v.template.custom_scale_rule : (can(regex("^[a-z0-9]$", item.name)))])
      )
    ])
    error_message = "[from validate.LowerCaseAlphaNumericWithHyphensAndPeriods: must match ^[a-z0-9]$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_apps : (
        v.template.custom_scale_rule == null || alltrue([for item in v.template.custom_scale_rule : (can(regex("^[a-z0-9]$", item.name)))])
      )
    ])
    error_message = "[from validate.LowerCaseAlphaNumericWithHyphensAndPeriods: must match ^[a-z0-9]$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_apps : (
        v.template.custom_scale_rule == null || alltrue([for item in v.template.custom_scale_rule : (contains(["activemq", "artemis-queue", "kafka", "pulsar", "aws-cloudwatch", "aws-dynamodb", "aws-dynamodb-streams", "aws-kinesis-stream", "aws-sqs-queue", "azure-app-insights", "azure-blob", "azure-data-explorer", "azure-eventhub", "azure-log-analytics", "azure-monitor", "azure-pipelines", "azure-servicebus", "azure-queue", "cassandra", "cpu", "cron", "datadog", "elasticsearch", "external", "external-push", "gcp-stackdriver", "gcp-storage", "gcp-pubsub", "graphite", "http", "huawei-cloudeye", "ibmmq", "influxdb", "kubernetes-workload", "liiklus", "memory", "metrics-api", "mongodb", "mssql", "mysql", "nats-jetstream", "stan", "tcp", "new-relic", "openstack-metric", "openstack-swift", "postgresql", "predictkube", "prometheus", "rabbitmq", "redis", "redis-cluster", "redis-sentinel", "redis-streams", "redis-cluster-streams", "redis-sentinel-streams", "selenium-grid", "solace-event-queue", "github-runner"], item.custom_rule_type))])
      )
    ])
    error_message = "must be one of: \"activemq\", \"artemis-queue\", \"kafka\", \"pulsar\", \"aws-cloudwatch\", \"aws-dynamodb\", \"aws-dynamodb-streams\", \"aws-kinesis-stream\", \"aws-sqs-queue\", \"azure-app-insights\", \"azure-blob\", \"azure-data-explorer\", \"azure-eventhub\", \"azure-log-analytics\", \"azure-monitor\", \"azure-pipelines\", \"azure-servicebus\", \"azure-queue\", \"cassandra\", \"cpu\", \"cron\", \"datadog\", \"elasticsearch\", \"external\", \"external-push\", \"gcp-stackdriver\", \"gcp-storage\", \"gcp-pubsub\", \"graphite\", \"http\", \"huawei-cloudeye\", \"ibmmq\", \"influxdb\", \"kubernetes-workload\", \"liiklus\", \"memory\", \"metrics-api\", \"mongodb\", \"mssql\", \"mysql\", \"nats-jetstream\", \"stan\", \"tcp\", \"new-relic\", \"openstack-metric\", \"openstack-swift\", \"postgresql\", \"predictkube\", \"prometheus\", \"rabbitmq\", \"redis\", \"redis-cluster\", \"redis-sentinel\", \"redis-streams\", \"redis-cluster-streams\", \"redis-sentinel-streams\", \"selenium-grid\", \"solace-event-queue\", \"github-runner\""
  }
  validation {
    condition = alltrue([
      for k, v in var.container_apps : (
        v.template.custom_scale_rule == null || alltrue([for item in v.template.custom_scale_rule : (item.authentication == null || alltrue([for item in item.authentication : (length(item.trigger_parameter) > 0)]))])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_apps : (
        v.template.custom_scale_rule == null || alltrue([for item in v.template.custom_scale_rule : (item.identity_id == null || ((can(regex("^(/[^/]+/[^/]+)+$", item.identity_id))) || (contains(["System"], item.identity_id))))])
      )
    ])
    error_message = "any of: must be a valid Azure resource ID; must be one of: \"System\""
  }
  validation {
    condition = alltrue([
      for k, v in var.container_apps : (
        v.template.http_scale_rule == null || alltrue([for item in v.template.http_scale_rule : (length(item.name) > 0)])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_apps : (
        v.template.http_scale_rule == null || alltrue([for item in v.template.http_scale_rule : (item.authentication == null || alltrue([for item in item.authentication : (item.trigger_parameter == null || (length(item.trigger_parameter) > 0))]))])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_apps : (
        v.template.tcp_scale_rule == null || alltrue([for item in v.template.tcp_scale_rule : (length(item.name) > 0)])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_apps : (
        v.template.tcp_scale_rule == null || alltrue([for item in v.template.tcp_scale_rule : (item.authentication == null || alltrue([for item in item.authentication : (item.trigger_parameter == null || (length(item.trigger_parameter) > 0))]))])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_apps : (
        v.template.volume == null || alltrue([for item in v.template.volume : (length(item.name) > 0)])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_apps : (
        v.template.volume == null || alltrue([for item in v.template.volume : (item.storage_type == null || (contains(["AzureFile", "EmptyDir", "NfsAzureFile", "Secret"], item.storage_type)))])
      )
    ])
    error_message = "must be one of: \"AzureFile\", \"EmptyDir\", \"NfsAzureFile\", \"Secret\""
  }
  validation {
    condition = alltrue([
      for k, v in var.container_apps : (
        v.template.volume == null || alltrue([for item in v.template.volume : (item.storage_name == null || ((can(regex("^([a-z])[a-z0-9-]{0,30}[a-z]?$", item.storage_name))) && (!can(regex("-$", item.storage_name))) && (!can(regex("--", item.storage_name)))))])
      )
    ])
    error_message = "all of: must consist of lower case alphanumeric characters or '-', start with an alphabetic character, and end with an alphanumeric character. The length must not be more than 32 characters; must not end with '-'; must not contain '--'"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_apps : (
        v.template.volume == null || alltrue([for item in v.template.volume : (item.mount_options == null || (length(item.mount_options) > 0))])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_apps : (
        v.template.termination_grace_period_seconds == null || (v.template.termination_grace_period_seconds >= 0 && v.template.termination_grace_period_seconds <= 600)
      )
    ])
    error_message = "must be between 0 and 600"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_apps : (
        contains(["Multiple", "Single"], v.revision_mode)
      )
    ])
    error_message = "must be one of: \"Multiple\", \"Single\""
  }
  validation {
    condition = alltrue([
      for k, v in var.container_apps : (
        v.ingress == null || (v.ingress.cors == null || (v.ingress.cors.max_age_in_seconds == null || (v.ingress.cors.max_age_in_seconds >= 0)))
      )
    ])
    error_message = "must be at least 0"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_apps : (
        v.ingress == null || (v.ingress.ip_security_restriction == null || alltrue([for item in v.ingress.ip_security_restriction : (contains(["Allow", "Deny"], item.action))]))
      )
    ])
    error_message = "must be one of: \"Allow\", \"Deny\""
  }
  validation {
    condition = alltrue([
      for k, v in var.container_apps : (
        v.ingress == null || (v.ingress.ip_security_restriction == null || alltrue([for item in v.ingress.ip_security_restriction : (length(item.name) > 0)]))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_apps : (
        v.ingress == null || (v.ingress.target_port >= 1 && v.ingress.target_port <= 65535)
      )
    ])
    error_message = "must be between 1 and 65535"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_apps : (
        v.ingress == null || (v.ingress.exposed_port == null || (v.ingress.exposed_port >= 1 && v.ingress.exposed_port <= 65535))
      )
    ])
    error_message = "must be between 1 and 65535"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_apps : (
        v.ingress == null || (alltrue([for item in v.ingress.traffic_weight : (item.label == null || (length(item.label) > 0))]))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_apps : (
        v.ingress == null || (alltrue([for item in v.ingress.traffic_weight : (item.revision_suffix == null || (length(item.revision_suffix) > 0))]))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_apps : (
        v.ingress == null || (alltrue([for item in v.ingress.traffic_weight : (item.percentage >= 0 && item.percentage <= 100)]))
      )
    ])
    error_message = "must be between 0 and 100"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_apps : (
        v.ingress == null || (v.ingress.transport == null || (contains(["auto", "http", "http2", "tcp"], v.ingress.transport)))
      )
    ])
    error_message = "must be one of: \"auto\", \"http\", \"http2\", \"tcp\""
  }
  validation {
    condition = alltrue([
      for k, v in var.container_apps : (
        v.ingress == null || (v.ingress.client_certificate_mode == null || (contains(["accept", "ignore", "require"], v.ingress.client_certificate_mode)))
      )
    ])
    error_message = "must be one of: \"accept\", \"ignore\", \"require\""
  }
  validation {
    condition = alltrue([
      for k, v in var.container_apps : (
        v.registry == null || alltrue([for item in v.registry : (length(item.server) > 0)])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_apps : (
        v.secret == null || alltrue([for item in v.secret : (item.identity == null || ((can(regex("^(/[^/]+/[^/]+)+$", item.identity))) || (contains(["System"], item.identity))))])
      )
    ])
    error_message = "any of: must be a valid Azure resource ID; must be one of: \"System\""
  }
  validation {
    condition = alltrue([
      for k, v in var.container_apps : (
        v.dapr == null || (v.dapr.app_protocol == null || (contains(["grpc", "http"], v.dapr.app_protocol)))
      )
    ])
    error_message = "must be one of: \"grpc\", \"http\""
  }
  validation {
    condition = alltrue([
      for k, v in var.container_apps : (
        v.identity == null || (contains(["UserAssigned", "SystemAssigned", "SystemAssigned, UserAssigned"], v.identity.type))
      )
    ])
    error_message = "must be one of: \"UserAssigned\", \"SystemAssigned\", \"SystemAssigned, UserAssigned\""
  }
  validation {
    condition = alltrue([
      for k, v in var.container_apps : (
        v.identity == null || (v.identity.identity_ids == null || (alltrue([for x in v.identity.identity_ids : can(regex("^(/[^/]+/[^/]+)+$", x))])))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_apps : (
        v.workload_profile_name == null || (length(v.workload_profile_name) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_apps : (
        v.max_inactive_revisions == null || (v.max_inactive_revisions >= 0 && v.max_inactive_revisions <= 100)
      )
    ])
    error_message = "must be between 0 and 100"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_apps : (
        v.tags == null || (length(v.tags) <= 50)
      )
    ])
    error_message = "[from tags.Validate: invalid when len(value) > 50]"
  }
  # Note: 25 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

