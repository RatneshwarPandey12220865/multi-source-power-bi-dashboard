# Loads the Olist CSVs into a PostgreSQL database called "olist".
# Asks for your PostgreSQL password once. Safe to run again: it reloads the olist tables.
param([string]$PgHost='localhost',[int]$Port=5432,[string]$User='postgres',[string]$Bin='C:\Program Files\PostgreSQL\18\bin',[switch]$NoPassword)
$ErrorActionPreference='Stop'
$psql=Join-Path $Bin 'psql.exe'; $data=(Resolve-Path "$PSScriptRoot\..\data\postgres").Path -replace '\\','/'
$old=$env:PGPASSWORD
if(-not $NoPassword){ $s=Read-Host "Password for PostgreSQL user $User" -AsSecureString; $env:PGPASSWORD=[Net.NetworkCredential]::new('',$s).Password }
function Invoke-Psql { & $psql -h $PgHost -p $Port -U $User -v ON_ERROR_STOP=1 -q @args; if($LASTEXITCODE){ throw "psql failed ($LASTEXITCODE)" } }
try {
  $exists = Invoke-Psql -d postgres -At -c "SELECT 1 FROM pg_database WHERE datname='olist'"
  if($exists -ne '1'){ Invoke-Psql -d postgres -c 'CREATE DATABASE olist' }
  Invoke-Psql -d olist -f "$PSScriptRoot\01_schema.sql"
  $load = @('BEGIN;','TRUNCATE olist.orders, olist.order_items, olist.customers;')
  foreach($t in 'orders','order_items','customers'){ $load += "\copy olist.$t FROM '$data/olist_${t}_dataset.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')" }
  $load += 'COMMIT;'
  $tmp=[IO.Path]::GetTempFileName(); [IO.File]::WriteAllLines($tmp,$load)
  try { Invoke-Psql -d olist -f $tmp } finally { Remove-Item $tmp }
  Invoke-Psql -d olist -f "$PSScriptRoot\02_quality_checks.sql"
} finally { $env:PGPASSWORD=$old }
