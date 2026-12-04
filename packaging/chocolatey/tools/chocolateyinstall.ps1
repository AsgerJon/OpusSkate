$ErrorActionPreference = 'Stop'

$toolsDir = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"
$zipPath  = Join-Path $toolsDir 'opus-skate-windows.zip'

Expand-Archive -Path $zipPath -DestinationPath $toolsDir -Force

Install-BinFile -Name 'opus-skate' -Path (Join-Path $toolsDir 'opus-skate.exe')
