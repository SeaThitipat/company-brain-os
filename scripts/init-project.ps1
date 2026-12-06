param(
  [ValidateSet('web', 'game-roblox', 'game-unity', 'mcu', 'research', 'all')]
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

function Remove-PlaybookAndDept([string]$playbook, [string]$dept) {
  if ($playbook) { Remove-Item (Join-Path $playbookDir $playbook) -ErrorAction SilentlyContinue }
  if ($dept) { Remove-Item (Join-Path $deptDir $dept) -ErrorAction SilentlyContinue }
}

switch ($Type) {
  'web' {
    Remove-PlaybookAndDept 'HARDWARE_MCU_PLAYBOOK.md' 'Hardware_MCU.md'
    Remove-PlaybookAndDept 'GAME_ROBLOX_PLAYBOOK.md' 'Game_Roblox.md'
    Remove-PlaybookAndDept 'GAME_UNITY_PLAYBOOK.md' 'Game_Unity.md'
  }
  'game-roblox' {
    Remove-PlaybookAndDept 'HARDWARE_MCU_PLAYBOOK.md' 'Hardware_MCU.md'
    Remove-PlaybookAndDept 'GAME_UNITY_PLAYBOOK.md' 'Game_Unity.md'
  }
  'game-unity' {
    Remove-PlaybookAndDept 'HARDWARE_MCU_PLAYBOOK.md' 'Hardware_MCU.md'
    Remove-PlaybookAndDept 'GAME_ROBLOX_PLAYBOOK.md' 'Game_Roblox.md'
  }
  'mcu' {
    Remove-PlaybookAndDept 'ART_DIRECTION_PLAYBOOK.md' 'Art_Direction.md'
    Remove-PlaybookAndDept 'DESIGN_UI_PLAYBOOK.md' 'Design_UI.md'
    Remove-PlaybookAndDept 'GAME_ROBLOX_PLAYBOOK.md' 'Game_Roblox.md'
    Remove-PlaybookAndDept 'GAME_UNITY_PLAYBOOK.md' 'Game_Unity.md'
  }
  'research' {
    Remove-PlaybookAndDept 'ART_DIRECTION_PLAYBOOK.md' 'Art_Direction.md'
    Remove-PlaybookAndDept 'DESIGN_UI_PLAYBOOK.md' 'Design_UI.md'
    Remove-PlaybookAndDept 'HARDWARE_MCU_PLAYBOOK.md' 'Hardware_MCU.md'
    Remove-PlaybookAndDept 'GAME_ROBLOX_PLAYBOOK.md' 'Game_Roblox.md'
    Remove-PlaybookAndDept 'GAME_UNITY_PLAYBOOK.md' 'Game_Unity.md'
  }
  'all' { }
}

Write-Host "Initialized Brain~ ($Type) at: $destBrain"
Write-Host "Next: Fill Brain~/01_Project/Overview.md and Brain~/01_Project/PROJECT_STACK.md."
