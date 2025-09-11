# === INSTALLAZIONE YT-DLP SU WINDOWS ===

# Metodo 1: Scoop (raccomandato - package manager per Windows)
# Prima installa Scoop se non ce l'hai
Set-ExecutionPolicy RemoteSigned -Scope CurrentUser
irm get.scoop.sh | iex

# Poi installa yt-dlp
scoop install yt-dlp

# Metodo 2: Chocolatey
# Se hai Chocolatey installato
choco install yt-dlp

# Metodo 3: pip (se hai Python)
pip install --upgrade yt-dlp

# Metodo 4: Winget (Windows 10/11)
winget install yt-dlp

# Metodo 5: Download diretto dell'eseguibile
# Vai su: https://github.com/yt-dlp/yt-dlp/releases/latest
# Scarica: yt-dlp.exe
# Mettilo in una cartella nel PATH (es. C:\Windows\System32 o crea C:\tools)

# === VERIFICA INSTALLAZIONE ===
yt-dlp --version

# === SETUP CONFIGURAZIONE ===
# Crea directory config (opzionale)
$ConfigDir = "$env:APPDATA\yt-dlp"
New-Item -ItemType Directory -Path $ConfigDir -Force

# === TEST RAPIDO ===
# Test con un singolo video
yt-dlp --extract-flat "https://www.youtube.com/watch?v=dQw4w9WgXcQ"

# === VERIFICA FFMPEG (per conversioni audio) ===
# Se necessario, installa ffmpeg
scoop install ffmpeg
# oppure
choco install ffmpeg