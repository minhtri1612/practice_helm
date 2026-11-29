{{/*
Expand the name of the chart.
*/}}
{{- define "helm-chart-demo-minhtri.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Create a default fully qualified app name.
We truncate at 63 chars because some Kubernetes name fields are limited to this (by the DNS naming spec).
If release name contains chart name it will be used as a full name.
*/}}
{{- define "helm-chart-demo-minhtri.fullname" -}}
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

{{/*
Create chart name and version as used by the chart label.
*/}}
{{- define "helm-chart-demo-minhtri.chart" -}}
{{- printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Common labels
*/}}
{{- define "helm-chart-demo-minhtri.labels" -}}
helm.sh/chart: {{ include "helm-chart-demo-minhtri.chart" . }}
{{ include "helm-chart-demo-minhtri.selectorLabels" . }}
{{- if .Chart.AppVersion }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
{{- end }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end }}

{{/*
Selector labels
*/}}
{{- define "helm-chart-demo-minhtri.selectorLabels" -}}
app.kubernetes.io/name: {{ include "helm-chart-demo-minhtri.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end }}

{{/*
Create the name of the service account to use
*/}}
{{- define "helm-chart-demo-minhtri.serviceAccountName" -}}
{{- if .Values.serviceAccount.create }}
{{- default (include "helm-chart-demo-minhtri.fullname" .) .Values.serviceAccount.name }}
{{- else }}
{{- default "default" .Values.serviceAccount.name }}
{{- end }}
{{- end }}

{{/*
Decide replicas from service.port:
  80-90   -> 1 pod
  443-445 -> 2 pods
  else    -> fail and stop the deployment
Also fail if the port is a float (e.g. 443.5) or not a number.
*/}}
{{- define "helm-chart-demo-minhtri.replicasByPort" -}}
{{- $raw := .Values.service.port -}}
{{- if not (or (kindIs "int" $raw) (kindIs "int64" $raw) (kindIs "float64" $raw)) -}}
{{- fail (printf "ERROR: service.port=%v is not an integer number. Deployment aborted." $raw) -}}
{{- end -}}
{{- if ne (float64 $raw) (float64 (int64 $raw)) -}}
{{- fail (printf "ERROR: service.port=%v is a float value. Port must be an integer. Deployment aborted." $raw) -}}
{{- end -}}
{{- $port := int $raw -}}
{{- if and (ge $port 80) (le $port 90) -}}
1
{{- else if and (ge $port 443) (le $port 445) -}}
2
{{- else -}}
{{- fail (printf "ERROR: service.port=%d is invalid. Allowed ranges: 80-90 (1 pod) or 443-445 (2 pods). Deployment aborted." $port) -}}
{{- end -}}
{{- end -}}