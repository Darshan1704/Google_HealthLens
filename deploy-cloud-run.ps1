<#
.SYNOPSIS
  Deploy HealthLens to Google Cloud Run (scale-to-zero, HTTPS) and apply 24h GCS upload retention.
#>
param(
  [Parameter(Mandatory=$true)][string]$ProjectId,
  [string]$Region = "asia-south1",
  [string]$ServiceName = "healthlens",
  [string]$GcsBucket = ""
)

$ErrorActionPreference = "Stop"
gcloud config set project $ProjectId

if ($GcsBucket) {
  Write-Host "Applying 24-hour auto-delete lifecycle policy to gs://$GcsBucket ..." -ForegroundColor Cyan
  gcloud storage buckets update "gs://$GcsBucket" --lifecycle-file=gcs-lifecycle-24h.json
}

Write-Host "Building & deploying $ServiceName to Cloud Run ($Region, scale-to-zero) ..." -ForegroundColor Cyan
gcloud run deploy $ServiceName `
  --source . `
  --region $Region `
  --allow-unauthenticated `
  --min-instances 0 `
  --max-instances 5 `
  --set-env-vars "APP_ENV=prod,MASK_PII=true,UPLOAD_RETENTION_HOURS=24,GOOGLE_CLOUD_PROJECT=$ProjectId,GOOGLE_CLOUD_LOCATION=global"
