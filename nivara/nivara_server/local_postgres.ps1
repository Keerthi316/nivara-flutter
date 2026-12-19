param([Parameter(Mandatory)][string]$Bin)
$ErrorActionPreference='Stop'
Set-Location $PSScriptRoot
foreach($mode in 'development','test'){
 $port=if($mode -eq 'test'){18090}else{8090}
 $dir=Join-Path $PSScriptRoot ".serverpod/$mode/postgres16"
 $ctl=Join-Path $Bin 'pg_ctl.exe'
 if(!(Test-Path "$dir/PG_VERSION")){
  if(Get-NetTCPConnection -State Listen -LocalPort $port -ErrorAction SilentlyContinue){throw 'Database port busy'}
  $section=$null
  $secret=$null
  foreach($line in Get-Content config/passwords.yaml){
   if($line -match '^([a-z]+):'){$section=$Matches[1]}
   if($section -eq $mode -and $line -match "^  database: '([^']+)'$"){$secret=$Matches[1]}
  }
  if(!$secret){throw 'Missing local password'}
  $pw=Join-Path $PSScriptRoot ('.serverpod/'+[guid]::NewGuid().ToString()+'.tmp')
  try {
   [IO.File]::WriteAllText($pw,$secret)
   & (Join-Path $Bin 'initdb.exe') -D $dir -U postgres --pwfile=$pw --auth=scram-sha-256 --encoding=UTF8 --locale=C
  } finally {
   $secret=$null
   Remove-Item -LiteralPath $pw
  }
  if($LASTEXITCODE){throw 'Database initialization failed'}
 }
 & $ctl status -D $dir *> $null
 if($LASTEXITCODE){
  & $ctl start -D $dir -l "$PSScriptRoot/.serverpod/$mode/postgres16.log" -o "-h 127.0.0.1 -p $port" -w
  if($LASTEXITCODE){throw 'Database startup failed'}
 }
}
