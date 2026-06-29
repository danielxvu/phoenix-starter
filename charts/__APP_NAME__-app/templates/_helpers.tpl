{{- define "app.name" -}}{{ .Chart.Name }}{{- end -}}
{{- define "app.imageRef" -}}
{{- $tag := .Values.app.tag | default .Chart.AppVersion -}}
{{ .Values.app.image }}:{{ $tag }}
{{- end -}}
