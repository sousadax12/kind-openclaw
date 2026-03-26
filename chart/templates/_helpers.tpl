{{/*
devteam Helm chart helpers
*/}}

{{/* Chart name (truncated to 63 chars) */}}
{{- define "devteam.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/* Full release name (release + chart, truncated to 63 chars) */}}
{{- define "devteam.fullname" -}}
{{- if .Values.fullnameOverride }}
{{- .Values.fullnameOverride | trunc 63 | trimSuffix "-" }}
{{- else }}
{{- $name := default .Chart.Name .Values.nameOverride }}
{{- if contains $name .Release.Name }}
{{- .Release.Name | trunc 63 | trimSuffix "-" }}
{{- else }}
{{- printf "%s-%s" .Release.Name $name | trunc 63 | trimSuffix "-" }}
{{- end }}
{{- end }}
{{- end }}

{{/* Target namespace */}}
{{- define "devteam.namespace" -}}
{{- default "devteam" .Values.global.namespace }}
{{- end }}

{{/* Chart label (used in selector labels) */}}
{{- define "devteam.chart" -}}
{{- printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/* Common labels applied to every resource */}}
{{- define "devteam.labels" -}}
helm.sh/chart: {{ include "devteam.chart" . }}
{{ include "devteam.selectorLabels" . }}
{{- if .Chart.AppVersion }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
{{- end }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end }}

{{/* Selector labels */}}
{{- define "devteam.selectorLabels" -}}
app.kubernetes.io/name: {{ include "devteam.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end }}

{{/*
Full name for a specific agent.
Call with: (dict "Root" $ "Key" $agentKey)
Returns: <release>-<agentKey>  (e.g. devteam-product-manager)
*/}}
{{- define "devteam.agentFullname" -}}
{{- printf "%s-%s" .Root.Release.Name .Key | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Name of the Secret that holds ANTHROPIC_API_KEY (and GITEA_* vars).
Returns existingSecret if set, otherwise the chart-managed secret name.
*/}}
{{- define "devteam.anthropicSecretName" -}}
{{- if .Values.anthropic.existingSecret }}
{{- .Values.anthropic.existingSecret }}
{{- else }}
{{- printf "%s-anthropic" (include "devteam.fullname" .) }}
{{- end }}
{{- end }}

{{/*
Name of the per-agent Secret that holds GITEA_TOKEN and GITEA_URL.
Call with: (dict "Root" $ "Key" $agentKey)
Returns: <release>-agent-<agentKey>  (e.g. devteam-agent-product-manager)
*/}}
{{- define "devteam.agentSecretName" -}}
{{- printf "%s-agent-%s" .Root.Release.Name .Key | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Internal Gitea HTTP URL (used in NOTES.txt and the init job).
Format: http://<release>-gitea.<namespace>.svc.cluster.local
*/}}
{{- define "devteam.giteaInternalURL" -}}
{{- printf "http://%s-gitea.%s.svc.cluster.local" .Release.Name (include "devteam.namespace" .) }}
{{- end }}
