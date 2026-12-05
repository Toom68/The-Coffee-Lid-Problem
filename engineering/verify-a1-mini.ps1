$ErrorActionPreference = 'Stop'
$taskArtifactRoot = Join-Path $PSScriptRoot 'artifacts\a1-mini-check'
New-Item -ItemType Directory -Path $taskArtifactRoot -Force | Out-Null
$taskCubeFile = Join-Path $taskArtifactRoot 'calibration-cube.stl'
$taskVertices = @(
    @(0,0,0), @(10,0,0), @(10,10,0), @(0,10,0),
    @(0,0,10), @(10,0,10), @(10,10,10), @(0,10,10)
)
$taskTriangles = @(
    @(0,2,1), @(0,3,2), @(4,5,6), @(4,6,7),
    @(0,1,5), @(0,5,4), @(1,2,6), @(1,6,5),
    @(2,3,7), @(2,7,6), @(3,0,4), @(3,4,7)
)
$taskStl = New-Object System.Text.StringBuilder
[void]$taskStl.AppendLine('solid calibration_cube')
foreach ($taskTriangle in $taskTriangles) {
    [void]$taskStl.AppendLine('facet normal 0 0 0')
    [void]$taskStl.AppendLine('outer loop')
    foreach ($taskVertexIndex in $taskTriangle) {
        [void]$taskStl.AppendLine('vertex ' + ($taskVertices[$taskVertexIndex] -join ' '))
    }
    [void]$taskStl.AppendLine('endloop')
    [void]$taskStl.AppendLine('endfacet')
}
[void]$taskStl.AppendLine('endsolid calibration_cube')
[IO.File]::WriteAllText($taskCubeFile, $taskStl.ToString())

& (Join-Path $PSScriptRoot 'slice-a1-mini.ps1') -Model $taskCubeFile -OutputDirectory $taskArtifactRoot
$taskProject = Join-Path $taskArtifactRoot 'calibration-cube.a1-mini.3mf'
Add-Type -AssemblyName System.IO.Compression.FileSystem
$taskZip = [IO.Compression.ZipFile]::OpenRead($taskProject)
try {
    $taskGcodeEntries = @($taskZip.Entries | Where-Object { $_.FullName -like '*.gcode' })
    if ($taskGcodeEntries.Count -lt 1) { throw 'Sliced project contains no G-code.' }
    $taskSettingsEntry = $taskZip.GetEntry('Metadata/project_settings.config')
    if (-not $taskSettingsEntry) { throw 'Sliced project contains no project settings.' }
    $taskReader = New-Object IO.StreamReader($taskSettingsEntry.Open())
    try { $taskSettings = $taskReader.ReadToEnd() | ConvertFrom-Json } finally { $taskReader.Dispose() }
    if ($taskSettings.printer_model -ne 'Bambu Lab A1 mini') { throw 'Wrong printer in exported project.' }
    if ([double]$taskSettings.nozzle_diameter[0] -ne 0.4) { throw 'Wrong nozzle in exported project.' }
    if ([double]$taskSettings.filament_diameter[0] -ne 1.75) { throw 'Wrong filament diameter in exported project.' }
    $taskReport = [ordered]@{
        passed = $true
        created_utc = [DateTime]::UtcNow.ToString('o')
        printer = $taskSettings.printer_model
        nozzle_mm = 0.4
        filament_mm = 1.75
        filament_type = $taskSettings.filament_type
        layer_height_mm = $taskSettings.layer_height
        build_area = $taskSettings.printable_area
        sliced_project = $taskProject
        gcode_entries = @($taskGcodeEntries | ForEach-Object { $_.FullName })
        bambu_studio_version = (Get-Item -LiteralPath 'C:\Program Files\Bambu Studio\bambu-studio.exe').VersionInfo.FileVersion
        scope = 'Local slicing/export verification only; no printer connection or print initiated.'
    }
    $taskReport | ConvertTo-Json -Depth 8 | Set-Content -LiteralPath (Join-Path $taskArtifactRoot 'report.json') -Encoding UTF8
    $taskReport | ConvertTo-Json -Depth 8
} finally {
    $taskZip.Dispose()
}
