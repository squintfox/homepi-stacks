include "root" {
  path = find_in_parent_folders("root.hcl")
}

include "redeploy" {
  path = find_in_parent_folders("redeploy.hcl")
}
