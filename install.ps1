# Link top-level skills from this checkout into a Windows agent skills directory.
[CmdletBinding(SupportsShouldProcess, DefaultParameterSetName = 'Single')]
param(
    [Parameter(ParameterSetName = 'Single')]
    [string]$Destination = (Join-Path $HOME '.agents\skills'),
    [Parameter(ParameterSetName = 'Interactive', Mandatory)]
    [switch]$Select
)

$ErrorActionPreference = 'Stop'
if ($env:OS -ne 'Windows_NT') { throw 'This installer requires Windows directory junctions.' }

$skills = @(Get-ChildItem -LiteralPath $PSScriptRoot -Directory | Where-Object {
    -not ($_.Attributes -band [IO.FileAttributes]::ReparsePoint) -and
    (Test-Path -LiteralPath (Join-Path $_.FullName 'SKILL.md') -PathType Leaf)
})
if (!$skills.Count) { Write-Output 'No top-level skills found.'; return }

$destinations = @($Destination)
if ($Select) {
    $folders = @($Destination)
    foreach ($dir in Get-ChildItem -LiteralPath $HOME -Directory -Force -Filter '.*' | Sort-Object Name) {
        if ($dir.Name -eq '.agents') { continue }
        $candidate = Join-Path $dir.FullName 'skills'
        if (Test-Path -LiteralPath $candidate -PathType Container -ErrorAction SilentlyContinue) {
            $folders += $candidate
        }
    }

    $checked = [bool[]]::new($folders.Count)
    $checked[0] = $true
    while ($true) {
        Write-Host 'Choose skill destinations (first folder is shared)'
        for ($i = 0; $i -lt $folders.Count; $i++) {
            $mark = if ($checked[$i]) { 'x' } else { ' ' }
            Write-Host ('  [{0}] {1}. {2}' -f $mark, ($i + 1), $folders[$i])
        }
        $choice = Read-Host 'Toggle numbers (e.g. 2,3), Enter to continue, Q to cancel'
        if ($null -eq $choice -or $choice.Trim() -eq 'q') { return }
        if (!$choice.Trim()) { break }
        $numbers = $choice.Trim() -split '[,\s]+' | Select-Object -Unique
        if (@($numbers | Where-Object { $_ -notmatch '^[1-9][0-9]{0,8}$' -or [int]$_ -gt $folders.Count }).Count) {
            Write-Warning 'Enter only the numbers shown.'
            continue
        }
        foreach ($number in $numbers) {
            $index = [int]$number - 1
            $checked[$index] = !$checked[$index]
        }
    }
    $destinations = @(for ($i = 0; $i -lt $folders.Count; $i++) {
        if ($checked[$i]) { $folders[$i] }
    })
    if (!$destinations.Count) { Write-Output 'No destinations selected.'; return }
}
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
