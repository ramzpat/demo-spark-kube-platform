module "team_workspace" {
  source = "../../modules/team-workspace"

  team_name    = "team-b"
  cpu_quota    = "8"
  memory_quota = "16Gi"
  pods_quota   = "15"
}
