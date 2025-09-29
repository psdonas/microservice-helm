{{- define "micro-service.serviceAccountName" -}}
{{- $serviceAccountName := (required "The serviceAccountName value must be specified." .Values.serviceAccountName) -}}
{{- printf $serviceAccountName -}}
{{- end -}}

{{- define "micro-service.chart" -}}
{{ .Chart.Name }}-{{ .Chart.Version }}
{{- end }}