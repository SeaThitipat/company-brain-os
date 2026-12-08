param(
  [ValidateSet('web', 'game-roblox', 'game-unity', 'mcu', 'research', 'all')]
  [string]$Type = 'all',
  [string]$Target = '.',
  [switch]$UpdateCore
)

$ErrorActionPreference = 'Stop'
$templateRoot = Split-Path -Parent $PSScriptRoot
$sourceBrain = Join-Path $templateRoot 'Brain~'
$resolvedTarget = (Resolve-Path $Target).Path
$destBrain = Join-Path $resolvedTarget 'Brain~'

function Remove-PlaybookAndDept([string]$brainRoot, [string]$playbook, [string]$dept) {
  $deptDir = Join-Path $brainRoot '01_Project\Departments'
  $playbookDir = Join-Path $brainRoot '00_Company_Rules\Playbooks'
  if ($playbook) { Remove-Item (Join-Path $playbookDir $playbook) -Force -ErrorAction SilentlyContinue }
  if ($dept) { Remove-Item (Join-Path $deptDir $dept) -Force -ErrorAction SilentlyContinue }
}

function Prune-BrainByType([string]$brainRoot, [string]$projectType) {
  $visualReview = Join-Path $brainRoot '06_Tools\visual-review.template.mjs'

  switch ($projectType) {
    'web' {
      Remove-PlaybookAndDept $brainRoot 'HARDWARE_MCU_PLAYBOOK.md' 'Hardware_MCU.md'
      Remove-PlaybookAndDept $brainRoot 'GAME_ROBLOX_PLAYBOOK.md' 'Game_Roblox.md'
      Remove-PlaybookAndDept $brainRoot 'GAME_UNITY_PLAYBOOK.md' 'Game_Unity.md'
    }
    'game-roblox' {
      Remove-PlaybookAndDept $brainRoot 'HARDWARE_MCU_PLAYBOOK.md' 'Hardware_MCU.md'
      Remove-PlaybookAndDept $brainRoot 'GAME_UNITY_PLAYBOOK.md' 'Game_Unity.md'
      Remove-Item $visualReview -Force -ErrorAction SilentlyContinue
    }
    'game-unity' {
      Remove-PlaybookAndDept $brainRoot 'HARDWARE_MCU_PLAYBOOK.md' 'Hardware_MCU.md'
      Remove-PlaybookAndDept $brainRoot 'GAME_ROBLOX_PLAYBOOK.md' 'Game_Roblox.md'
      Remove-Item $visualReview -Force -ErrorAction SilentlyContinue
    }
    'mcu' {
      Remove-PlaybookAndDept $brainRoot 'ART_DIRECTION_PLAYBOOK.md' 'Art_Direction.md'
      Remove-PlaybookAndDept $brainRoot 'DESIGN_UI_PLAYBOOK.md' 'Design_UI.md'
      Remove-PlaybookAndDept $brainRoot 'GAME_ROBLOX_PLAYBOOK.md' 'Game_Roblox.md'
      Remove-PlaybookAndDept $brainRoot 'GAME_UNITY_PLAYBOOK.md' 'Game_Unity.md'
      Remove-Item $visualReview -Force -ErrorAction SilentlyContinue
    }
    'research' {
      Remove-PlaybookAndDept $brainRoot 'ART_DIRECTION_PLAYBOOK.md' 'Art_Direction.md'
      Remove-PlaybookAndDept $brainRoot 'DESIGN_UI_PLAYBOOK.md' 'Design_UI.md'
      Remove-PlaybookAndDept $brainRoot 'HARDWARE_MCU_PLAYBOOK.md' 'Hardware_MCU.md'
      Remove-PlaybookAndDept $brainRoot 'GAME_ROBLOX_PLAYBOOK.md' 'Game_Roblox.md'
      Remove-PlaybookAndDept $brainRoot 'GAME_UNITY_PLAYBOOK.md' 'Game_Unity.md'
      Remove-Item $visualReview -Force -ErrorAction SilentlyContinue
    }
    'all' { }
  }
}

if ($UpdateCore) {
  if (-not (Test-Path $destBrain)) {
    throw "Destination '$destBrain' does not exist. Run without -UpdateCore for a fresh install."
  }

  $stageDir = Join-Path ([System.IO.Path]::GetTempPath()) ("brain-stage-" + [System.Guid]::NewGuid().ToString('N'))
  try {
    Copy-Item -Path $sourceBrain -Destination $stageDir -Recurse -Force
    Prune-BrainByType -brainRoot $stageDir -projectType $Type

    Copy-Item -Path (Join-Path $stageDir 'AGENTS.md') -Destination (Join-Path $destBrain 'AGENTS.md') -Force

    foreach ($syncFolder in @('00_Company_Rules', '06_Tools')) {
      $destFolder = Join-Path $destBrain $syncFolder
      if (Test-Path $destFolder) {
        Remove-Item -Path $destFolder -Recurse -Force
      }
      Copy-Item -Path (Join-Path $stageDir $syncFolder) -Destination $destFolder -Recurse -Force
    }
  }
  finally {
    if (Test-Path $stageDir) {
      Remove-Item -Path $stageDir -Recurse -Force -ErrorAction SilentlyContinue
    }
  }

  Write-Host "Synced Brain~ core ($Type) at: $destBrain"
  Write-Host "Preserved: 01_Project/, 02_Tasks/, 03_Reports/, 04_Logs/, 05_Diagrams/."
  exit 0
}

if (Test-Path $destBrain) {
  throw "Destination '$destBrain' already exists. Pass -UpdateCore to sync core rules, or remove/back it up first."
}

Copy-Item -Path $sourceBrain -Destination $destBrain -Recurse -Force
Prune-BrainByType -brainRoot $destBrain -projectType $Type

Write-Host "Initialized Brain~ ($Type) at: $destBrain"
Write-Host "Next: Fill Brain~/01_Project/Overview.md and Brain~/01_Project/PROJECT_STACK.md."
