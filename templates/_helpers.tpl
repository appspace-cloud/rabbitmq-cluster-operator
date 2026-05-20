{{- define "rabbitmq-cluster-operator.name" -}}
{{- .Chart.Name }}
{{- end }}

{{- define "rabbitmq-cluster-operator.labels" -}}
helm.sh/chart: {{ .Chart.Name }}-{{ .Chart.Version }}
app.kubernetes.io/name: {{ include "rabbitmq-cluster-operator.name" . }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end }}
