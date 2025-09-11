# Script PowerShell per download playlist YouTube di grandi dimensioni
# Salva come: download_playlist.ps1

param(
    [Parameter(Mandatory=$true)]
    [string]$PlaylistUrl,
    [string]$OutputDir = ".\downloaded_music"
)

# Configurazione
$LogFile = Join-Path $OutputDir "download_log.txt"
$ArchiveFile = Join-Path $OutputDir "downloaded_archive.txt"

# Crea directory se non esiste
if (!(Test-Path $OutputDir)) {
    New-Item -ItemType Directory -Path $OutputDir -Force
    Write-Host "Creata directory: $OutputDir" -ForegroundColor Green
}

# Log inizio
$StartTime = Get-Date
"Inizio download playlist: $StartTime" | Tee-Object -FilePath $LogFile -Append

Write-Host "Avvio download playlist..." -ForegroundColor Yellow
Write-Host "URL: $PlaylistUrl" -ForegroundColor Cyan
Write-Host "Directory output: $OutputDir" -ForegroundColor Cyan

# Comando yt-dlp ottimizzato
$YtDlpArgs = @(
    '--extract-flat'
    '--no-warnings'
    '--ignore-errors'
    '--continue'
    '--no-overwrites'
    "--download-archive", $ArchiveFile
    "--output", "$OutputDir\%(uploader)s - %(title)s.%(ext)s"
    '--format', 'bestaudio[ext=m4a]/bestaudio[ext=mp3]/bestaudio'
    '--embed-metadata'
    '--add-metadata'
    '--write-info-json'
    '--sleep-interval', '1'
    '--max-sleep-interval', '3'
    '--retries', '10'
    '--fragment-retries', '10'
    '--retry-sleep', '5'
    '--abort-on-unavailable-fragment'
    '--concurrent-fragments', '3'
    '--throttled-rate', '100K'
    '--playlist-start', '1'
    '--playlist-end', '2400'
    '--verbose'
    $PlaylistUrl
)

try {
    # Esegui yt-dlp e cattura output
    & yt-dlp @YtDlpArgs 2>&1 | Tee-Object -FilePath $LogFile -Append
    
    $EndTime = Get-Date
    $Duration = $EndTime - $StartTime
    
    "Download completato: $EndTime" | Tee-Object -FilePath $LogFile -Append
    "Durata totale: $($Duration.ToString())" | Tee-Object -FilePath $LogFile -Append
    
    # Statistiche finali
    $AudioFiles = Get-ChildItem -Path $OutputDir -Include "*.m4a", "*.mp3" -Recurse
    $TotalSize = ($AudioFiles | Measure-Object -Property Length -Sum).Sum / 1MB
    
    "=== STATISTICHE FINALI ===" | Tee-Object -FilePath $LogFile -Append
    "File scaricati: $($AudioFiles.Count)" | Tee-Object -FilePath $LogFile -Append
    "Spazio utilizzato: $([math]::Round($TotalSize, 2)) MB" | Tee-Object -FilePath $LogFile -Append
    
    Write-Host "`nDownload completato!" -ForegroundColor Green
    Write-Host "File scaricati: $($AudioFiles.Count)" -ForegroundColor Green
    Write-Host "Spazio utilizzato: $([math]::Round($TotalSize, 2)) MB" -ForegroundColor Green
    
} catch {
    Write-Error "Errore durante il download: $_"
    $_ | Tee-Object -FilePath $LogFile -Append
}