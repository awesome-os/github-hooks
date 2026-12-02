# SPDX-License-Identifier: BSD-3-Clause
# install-hooks.ps1 — Install awesome-os/github-hooks into a bare local forge or client/runner repo.
param(
  [string]$Forge = "",
  [switch]$Global
)

$ErrorActionPreference = 'Stop'
$Root = Split-Path -Parent $MyInvocation.MyCommand.Path
$HooksDir = Join-Path $Root 'hooks'
$ConfPath = Join-Path $Root 'forge-mirror.conf'

if ($Forge -ne "") {
  $ForgeHooks = Join-Path $Forge 'hooks'
  New-Item -ItemType Directory -Force -Path $ForgeHooks | Out-Null
  Copy-Item -Force (Join-Path $HooksDir 'post-receive') (Join-Path $ForgeHooks 'post-receive')
  Copy-Item -Force $ConfPath (Join-Path $Forge 'forge-mirror.conf')
  Write-Host "[github-hooks] Installed server-side post-receive + forge-mirror.conf into $Forge"
  exit 0
}

if ($Global) {
  git config --global core.hooksPath $HooksDir
  Write-Host "[github-hooks] Configured global core.hooksPath = $HooksDir"
} else {
  git config core.hooksPath $HooksDir
  Write-Host "[github-hooks] Configured repo core.hooksPath = $HooksDir"
}
