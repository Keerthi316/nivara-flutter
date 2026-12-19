# Use -Studio to attach App Studio after local PostgreSQL and Serverpod are ready.
param([switch]$Studio)
$ErrorActionPreference = 'Stop'
$env:Path = "$HOME/develop/flutter/bin;$HOME/AppData/Local/Dart/install/bin;$env:Path"
function Test-NivaraEndpoint([string]$Url, [string]$Pattern) {
    try {
        $response = Invoke-WebRequest -UseBasicParsing -Uri $Url -TimeoutSec 5
        return ($response.StatusCode -eq 200 -and ($Pattern -eq '.*' -or $response.Content -match $Pattern))
    } catch {
        return $false
    }
}
Push-Location "$PSScriptRoot/nivara_server"
try {
    if (-not (Test-NivaraEndpoint 'http://localhost:8180/readyz' '.*')) {
        & ./local_postgres.ps1 -Bin "$PWD/.serverpod/pgsql/bin"
        foreach ($name in 'OPENROUTER_API_KEY','OPENROUTER_MODEL') {
            $saved = [Environment]::GetEnvironmentVariable($name, 'User')
            if ($saved) { [Environment]::SetEnvironmentVariable($name, $saved, 'Process') }
        }
        serverpod runner start --no-docker
        if ($LASTEXITCODE) { throw 'Serverpod failed to start. Check App Studio logs.' }
        for ($attempt = 0; $attempt -lt 30; $attempt++) {
            if (Test-NivaraEndpoint 'http://localhost:8180/readyz' '.*') { break }
            Start-Sleep -Seconds 1
        }
        if ($attempt -eq 30) { throw 'Serverpod is not ready on port 8180.' }
    }
    Write-Host 'Serverpod ready on port 8180.'
    if ($Studio) {
        if (-not (Get-Process appstudio -ErrorAction SilentlyContinue)) {
            Start-Process -FilePath "$env:LOCALAPPDATA/Programs/App Studio/appstudio.exe"
        }
        Write-Host 'Open nivara_server in App Studio to attach to this runner.'
        return
    }
    if (Test-NivaraEndpoint 'http://localhost:8361/' 'nivara') {
        Write-Host 'NIVARA is already running. Use http://localhost:8361/'
        return
    }
    if (Get-NetTCPConnection -State Listen -LocalPort 8361 -ErrorAction SilentlyContinue) {
        throw 'Port 8361 is busy. If Flutter is compiling, wait for it to finish.'
    }
    Set-Location "$PSScriptRoot/nivara_flutter"
    if (-not (Test-Path '.dart_tool/package_config.json')) {
        flutter pub get
        if ($LASTEXITCODE) { throw 'Flutter dependencies could not be installed.' }
    }
    flutter run --no-pub -d web-server --web-hostname=localhost --web-port=8361 --dart-define=SERVER_URL=http://localhost:8180/
    if ($LASTEXITCODE) { throw 'Flutter failed to start.' }
} finally {
    Pop-Location
}
