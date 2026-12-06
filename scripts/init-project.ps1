param(
  [ValidateSet('web', 'game', 'mcu', 'research', 'all')]
  [string]$Type = 'all',
  [string]$Target = '.'
)

$ErrorActionPreference = 'Stop'
$templateRoot = Split-Path -Parent $PSScriptRoot
$sourceBrain = Join-Path $templateRoot 'Brain~'
$destBrain = Join-Path (Resolve-Path $Target) 'Brain~'

if (Test-Path $destBrain) {
  throw "Destination '$destBrain' already exists. Remove or back it up first."
}

Copy-Item -Path $sourceBrain -Destination $destBrain -Recurse -Force

$deptDir = Join-Path $destBrain '01_Project\Departments'
$playbookDir = Join-Path $destBrain '00_Company_Rules\Playbooks'

switch ($Type) {
  'web' {
    Remove-Item (Join-Path $deptDir 'Hardware_MCU.md') -ErrorAction SilentlyContinue
    Remove-Item (Join-Path $playbookDir 'HARDWARE_MCU_PLAYBOOK.md') -ErrorAction SilentlyContinue
  }
  'game' {
    Remove-Item (Join-Path $deptDir 'Hardware_MCU.md') -ErrorAction SilentlyContinue
    Remove-Item (Join-Path $playbookDir 'HARDWARE_MCU_PLAYBOOK.md') -ErrorAction SilentlyContinue
  }
  'mcu' {
    Remove-Item (Join-Path $deptDir 'Art_Direction.md') -ErrorAction SilentlyContinue
    Remove-Item (Join-Path $deptDir 'Design_UI.md') -ErrorAction SilentlyContinue
    Remove-Item (Join-Path $playbookDir 'ART_DIRECTION_PLAYBOOK.md') -ErrorAction SilentlyContinue
    Remove-Item (Join-Path $playbookDir 'DESIGN_UI_PLAYBOOK.md') -ErrorAction SilentlyContinue
  }
  'research' {
    Remove-Item (Join-Path $deptDir 'Art_Direction.md') -ErrorAction SilentlyContinue
    Remove-Item (Join-Path $deptDir 'Design_UI.md') -ErrorAction SilentlyContinue
    Remove-Item (Join-Path $deptDir 'Hardware_MCU.md') -ErrorAction SilentlyContinue
    Remove-Item (Join-Path $playbookDir 'ART_DIRECTION_PLAYBOOK.md') -ErrorAction SilentlyContinue
    Remove-Item (Join-Path $playbookDir 'DESIGN_UI_PLAYBOOK.md') -ErrorAction SilentlyContinue
    Remove-Item (Join-Path $playbookDir 'HARDWARE_MCU_PLAYBOOK.md') -ErrorAction SilentlyContinue
  }
  'all' { }
}

Write-Host "Initialized Brain~ ($Type) at: $destBrain"
Write-Host "Next: Fill Brain~/01_Project/Overview.md and Brain~/01_Project/PROJECT_STACK.md."
