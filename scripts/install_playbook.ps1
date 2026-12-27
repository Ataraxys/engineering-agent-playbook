[CmdletBinding()]
param(
    [Parameter(Mandatory = $true, Position = 0)]
    [string]$TargetRepository,
    [switch]$IncludeCopilotAgents
)

$ErrorActionPreference = "Stop"
$Source = (Resolve-Path (Join-Path $PSScriptRoot "..")).Path
$Target = (Resolve-Path $TargetRepository).Path

function Copy-PlaybookFile {
    param([string]$SourcePath, [string]$RelativePath)

    $Destination = Join-Path $Target $RelativePath
    $DestinationDirectory = Split-Path -Parent $Destination
    if (-not (Test-Path $DestinationDirectory)) {
        New-Item -ItemType Directory -Path $DestinationDirectory -Force | Out-Null
    }

    if (Test-Path $Destination) {
        Write-Host "SKIP existing: $RelativePath"
    }
    else {
        Copy-Item -LiteralPath $SourcePath -Destination $Destination
        Write-Host "ADD          : $RelativePath"
    }
}

function Copy-PlaybookTree {
    param([string]$RelativeDirectory)

    $Directory = Join-Path $Source $RelativeDirectory
    if (-not (Test-Path $Directory)) { return }

    Get-ChildItem -LiteralPath $Directory -File -Recurse | ForEach-Object {
        $RelativePath = [IO.Path]::GetRelativePath($Source, $_.FullName).Replace("\", "/")
        Copy-PlaybookFile -SourcePath $_.FullName -RelativePath $RelativePath
    }
}

Copy-PlaybookFile -SourcePath (Join-Path $Source "AGENTS.md") -RelativePath "AGENTS.md"
Copy-PlaybookFile -SourcePath (Join-Path $Source ".github/copilot-instructions.md") -RelativePath ".github/copilot-instructions.md"

@("principles", "workflows", "templates", ".agents/skills") | ForEach-Object {
    Copy-PlaybookTree -RelativeDirectory $_
}

if ($IncludeCopilotAgents) {
    Copy-PlaybookTree -RelativeDirectory ".github/agents"
}

Write-Host ""
Write-Host "Installation completed without overwriting existing files."
Write-Host "Review skipped files and merge the generic guidance into existing project instructions."
Write-Host "Add the project's own vision, architecture, domain invariants, commands, and release criteria."
