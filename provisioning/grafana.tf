data "scaleway_account_project" "project" {}

resource "scaleway_iam_application" "otel_collector" {
  name = "OpenTelemetry Collector"
}

resource "scaleway_iam_policy" "otel_collector" {
  name = "OpenTelemetry Collector"

  application_id = scaleway_iam_application.otel_collector.id
  rule {
    project_ids          = [data.scaleway_account_project.project.project_id]
    permission_set_names = ["ObservabilityFullAccess"]
  }
}

resource "scaleway_iam_api_key" "otel_collector" {
  application_id = scaleway_iam_application.otel_collector.id
  description    = "Cockpit | OpenTelemetry Collector"
}

output "cockpit_push_secret_key" {
  value     = scaleway_iam_api_key.otel_collector.secret_key
  sensitive = true
}

resource "scaleway_cockpit_source" "traefik_logs" {
  project_id = data.scaleway_account_project.project.project_id

  name           = "traefik_logs"
  type           = "logs"
  retention_days = 7
}

output "traefik_logs_push_url" {
  value = scaleway_cockpit_source.traefik_logs.push_url
}

resource "scaleway_cockpit_source" "traefik_metrics" {
  project_id = data.scaleway_account_project.project.project_id

  name           = "traefik_metrics"
  type           = "metrics"
  retention_days = 7
}

output "traefik_metrics_push_url" {
  value = scaleway_cockpit_source.traefik_metrics.push_url
}

resource "scaleway_cockpit_source" "traefik_traces" {
  project_id = data.scaleway_account_project.project.project_id

  name           = "traefik_traces"
  type           = "traces"
  retention_days = 7
}

output "traefik_traces_push_url" {
  value = scaleway_cockpit_source.traefik_traces.push_url
}

data "scaleway_cockpit_grafana" "main" {
  project_id = data.scaleway_account_project.project.project_id
}

resource "onepassword_item" "grafana_login" {
  vault = data.onepassword_vault.iac_vault.uuid

  title    = "Scaleway Grafana | www"
  category = "login"

  url = data.scaleway_cockpit_grafana.main.grafana_url
}
