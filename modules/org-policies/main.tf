# Org policies cốt lõi theo Security Foundations Blueprint.
# WAF: Security, Privacy & Compliance.

# --- Boolean constraints ---
resource "google_org_policy_policy" "disable_sa_key_creation" {
  count  = var.disable_sa_key_creation ? 1 : 0
  name   = "${var.parent}/policies/iam.disableServiceAccountKeyCreation"
  parent = var.parent
  spec {
    rules {
      enforce = "TRUE"
    }
  }
}

resource "google_org_policy_policy" "skip_default_network" {
  count  = var.disable_default_network_creation ? 1 : 0
  name   = "${var.parent}/policies/compute.skipDefaultNetworkCreation"
  parent = var.parent
  spec {
    rules {
      enforce = "TRUE"
    }
  }
}

resource "google_org_policy_policy" "require_os_login" {
  count  = var.require_os_login ? 1 : 0
  name   = "${var.parent}/policies/compute.requireOsLogin"
  parent = var.parent
  spec {
    rules {
      enforce = "TRUE"
    }
  }
}

resource "google_org_policy_policy" "vm_external_ip" {
  count  = var.disable_vm_external_ip ? 1 : 0
  name   = "${var.parent}/policies/compute.vmExternalIpAccess"
  parent = var.parent
  spec {
    rules {
      deny_all = "TRUE"
    }
  }
}

resource "google_org_policy_policy" "sql_public_ip" {
  count  = var.restrict_sql_public_ip ? 1 : 0
  name   = "${var.parent}/policies/sql.restrictPublicIp"
  parent = var.parent
  spec {
    rules {
      enforce = "TRUE"
    }
  }
}

resource "google_org_policy_policy" "uniform_bucket_access" {
  count  = var.uniform_bucket_level_access ? 1 : 0
  name   = "${var.parent}/policies/storage.uniformBucketLevelAccess"
  parent = var.parent
  spec {
    rules {
      enforce = "TRUE"
    }
  }
}

# --- List constraints ---
resource "google_org_policy_policy" "allowed_domains" {
  count  = length(var.allowed_policy_member_domains) > 0 ? 1 : 0
  name   = "${var.parent}/policies/iam.allowedPolicyMemberDomains"
  parent = var.parent
  spec {
    rules {
      values {
        allowed_values = var.allowed_policy_member_domains
      }
    }
  }
}

resource "google_org_policy_policy" "resource_locations" {
  count  = length(var.allowed_resource_locations) > 0 ? 1 : 0
  name   = "${var.parent}/policies/gcp.resourceLocations"
  parent = var.parent
  spec {
    rules {
      values {
        allowed_values = var.allowed_resource_locations
      }
    }
  }
}
