# Link top-level skills from this checkout into a Windows agent skills directory.
[CmdletBinding(SupportsShouldProcess, DefaultParameterSetName = 'Interactive')]
param(
    [Parameter(ParameterSetName = 'Single')]
    [string]$Destination = (Join-Path $HOME '.agents\skills'),
    [Parameter(ParameterSetName = 'Interactive')]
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
if ($PSCmdlet.ParameterSetName -eq 'Interactive') {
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
    if ([Console]::IsInputRedirected -or [Console]::IsOutputRedirected) {
        throw 'Open an interactive terminal or specify -Destination for unattended use.'
    }
    $row = 0
    Write-Host 'Choose skill destinations'
    Write-Host 'Up/Down: move   Space: toggle   Enter: apply   Esc: cancel'
    while ($true) {
        $width = [Math]::Max(10, [Console]::WindowWidth - 1)
        $height = [Math]::Max(1, [Console]::WindowHeight - 4)
        $start = [Math]::Max(0, $row - $height + 1)
        $end = [Math]::Min($folders.Count, $start + $height)
        for ($i = $start; $i -lt $end; $i++) {
            $mark = if ($checked[$i]) { 'x' } else { ' ' }
            $pointer = if ($i -eq $row) { '>' } else { ' ' }
            $label = $folders[$i]
            if ($label.Length + 6 -gt $width) {
                $label = '...' + $label.Substring($label.Length - ($width - 9))
            }
            Write-Host ("$pointer [$mark] $label".PadRight($width))
        }
        $key = [Console]::ReadKey($true).Key
        if ($key -eq 'Escape' -or $key -eq 'Q') { Write-Host 'Cancelled.'; return }
        if ($key -eq 'Enter') { break }
        switch ($key) {
            'UpArrow'   { $row = ($row + $folders.Count - 1) % $folders.Count }
            'DownArrow' { $row = ($row + 1) % $folders.Count }
            'Spacebar'  { $checked[$row] = !$checked[$row] }
        }
        $top = [Math]::Max(0, [Console]::CursorTop - ($end - $start))
        [Console]::SetCursorPosition(0, $top)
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
