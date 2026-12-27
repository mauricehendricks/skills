# Link top-level skills from this checkout into a Windows agent skills directory.
[CmdletBinding(SupportsShouldProcess, DefaultParameterSetName = 'Single')]
param(
    [Parameter(ParameterSetName = 'Single')]
    [string]$Destination = (Join-Path $HOME '.agents\skills'),
    [Parameter(ParameterSetName = 'Both', Mandatory)]
    [switch]$All
)

$ErrorActionPreference = 'Stop'
if ($env:OS -ne 'Windows_NT') { throw 'This installer requires Windows directory junctions.' }

$skills = @(Get-ChildItem -LiteralPath $PSScriptRoot -Directory | Where-Object {
    -not ($_.Attributes -band [IO.FileAttributes]::ReparsePoint) -and
    (Test-Path -LiteralPath (Join-Path $_.FullName 'SKILL.md') -PathType Leaf)
})
if (!$skills.Count) { Write-Output 'No top-level skills found.'; return }

$destinations = @($Destination)
if ($All) { $destinations += Join-Path $HOME '.claude\skills' }
$conflicts = 0
foreach ($target in $destinations) {
    $Destination = $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($target)
    $entries = @{}
    if (Test-Path -LiteralPath $Destination) {
        if (!(Test-Path -LiteralPath $Destination -PathType Container)) { throw "Expected a directory at $Destination" }
        # Include hidden entries and broken links so names are never silently reused.
        Get-ChildItem -LiteralPath $Destination -Force | ForEach-Object { $entries[$_.Name] = $_ }
    } elseif ($PSCmdlet.ShouldProcess($Destination, 'Create skills directory')) {
        [void][IO.Directory]::CreateDirectory($Destination)
    }

    foreach ($skill in $skills) {
        $path = Join-Path $Destination $skill.Name
        $entry = $entries[$skill.Name]
        if ($entry) {
            if ($entry.LinkType -in 'Junction','SymbolicLink' -and
                $entry.Target -contains $skill.FullName -and (Test-Path -LiteralPath $path -PathType Container)) {
                Write-Output "Already linked: $path"
            } else {
                Write-Warning "Conflict at $path. Left untouched. Expected a link to $($skill.FullName)"
                $conflicts++
            }
        } elseif ($PSCmdlet.ShouldProcess($path, "Create junction to $($skill.FullName)")) {
            New-Item -ItemType Junction -Path $path -Target $skill.FullName | Out-Null
            Write-Output "Linked: $path"
        }
    }
}
if ($conflicts) { throw "$conflicts name conflict(s). Review the warnings above." }
