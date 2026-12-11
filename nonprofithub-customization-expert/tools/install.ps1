$ErrorActionPreference = "Stop"
$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$SkillRoot = Split-Path -Parent $ScriptDir
if ($SkillRoot.Contains("%") -or $SkillRoot.Contains("`n")) {
    throw "Skill path must not contain '%' or newline characters."
}

$TargetDir = Join-Path $env:LOCALAPPDATA "NonprofitHub\bin"
New-Item -ItemType Directory -Force -Path $TargetDir | Out-Null
$LauncherCmd = Join-Path $TargetDir "nphub.cmd"
$Marker = "REM managed-by: nonprofithub-customization-expert"

if ((Test-Path $LauncherCmd) -and -not ((Get-Content $LauncherCmd -Raw) -match "managed-by: nonprofithub-customization-expert")) {
    throw "Existing unmanaged file at $LauncherCmd; refusing to overwrite."
}

$Content = "@echo off`r`n$Marker`r`nif `"%NPH_SKILL_ROOT%`"==`"`" set `"NPH_SKILL_ROOT=$SkillRoot`"`r`ncall `"$ScriptDir\bin\nphub.cmd`" %*`r`n"
Set-Content -Path $LauncherCmd -Value $Content -Encoding Ascii

$UserPath = [Environment]::GetEnvironmentVariable("Path", "User")
if (-not $UserPath) { $UserPath = "" }
if (-not ($UserPath.Split(";") -contains $TargetDir)) {
    $NewPath = if ($UserPath) { "$TargetDir;$UserPath" } else { $TargetDir }
    [Environment]::SetEnvironmentVariable("Path", $NewPath, "User")
}
if (-not ($env:Path.Split(";") -contains $TargetDir)) {
    $env:Path = "$TargetDir;$env:Path"
}
Write-Host "Installed nphub launcher -> $LauncherCmd (NPH_SKILL_ROOT=$SkillRoot)"
