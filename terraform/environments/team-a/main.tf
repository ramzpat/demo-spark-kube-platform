module "team_workspace" {
  source = "../../modules/team-workspace"

  team_name    = "team-a"
  cpu_quota    = "5"
  memory_quota = "10Gi"
  pods_quota   = "10"
}
