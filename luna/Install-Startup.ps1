$ErrorActionPreference = 'Stop'
$startup = [Environment]::GetFolderPath('Startup')
$link = (New-Object -ComObject WScript.Shell).CreateShortcut((Join-Path $startup 'Luna.lnk'))
$link.TargetPath = (Resolve-Path (Join-Path $PSScriptRoot 'Luna.cmd')).Path
$link.WorkingDirectory = $PSScriptRoot
$link.Description = 'Luna local assistant'
$link.Save()
Write-Output "Installed $startup\Luna.lnk"
