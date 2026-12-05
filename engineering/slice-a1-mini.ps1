param(
    [Parameter(Mandatory = $true)]
    [string]$Model,
    [string]$OutputDirectory = (Join-Path $PSScriptRoot 'artifacts\a1-mini'),
    [ValidateSet('PLA', 'PETG')]
    [string]$Material = 'PLA'
)

$ErrorActionPreference = 'Stop'
$taskBambuRoot = 'C:\Program Files\Bambu Studio'
$taskBambuExecutable = Join-Path $taskBambuRoot 'bambu-studio.exe'
$taskProfileRoot = Join-Path $taskBambuRoot 'resources\profiles\BBL'
$taskMachine = Join-Path $taskProfileRoot 'machine\Bambu Lab A1 mini 0.4 nozzle.json'
$taskProcess = Join-Path $taskProfileRoot 'process\0.20mm Standard @BBL A1M.json'
$taskFilament = Join-Path $taskProfileRoot "filament\Generic $Material @BBL A1M.json"
$taskModelPath = (Resolve-Path -LiteralPath $Model).Path
New-Item -ItemType Directory -Path $OutputDirectory -Force | Out-Null
$taskOutputPath = (Resolve-Path -LiteralPath $OutputDirectory).Path
$taskStandardOutput = Join-Path $taskOutputPath 'slice.log'
$taskStandardErrors = Join-Path $taskOutputPath 'slice-errors.log'
$taskProjectName = [IO.Path]::GetFileNameWithoutExtension($taskModelPath) + '.a1-mini.3mf'

foreach ($taskRequired in @($taskBambuExecutable, $taskMachine, $taskProcess, $taskFilament)) {
    if (-not (Test-Path -LiteralPath $taskRequired)) {
        throw "Required Bambu Studio resource is missing: $taskRequired"
    }
}

# Bambu's CLI requires complete configurations; bundled resource profiles are
# deltas with inherits/include references that the CLI does not expand.
function Resolve-TaskBambuProfile {
    param([string]$ProfilePath, [string[]]$Chain = @())
    $taskProfilePath = (Resolve-Path -LiteralPath $ProfilePath).Path
    if ($Chain -contains $taskProfilePath) { throw "Circular Bambu profile reference: $taskProfilePath" }
    $taskNode = Get-Content -LiteralPath $taskProfilePath -Raw | ConvertFrom-Json
    $taskMerged = @{}
    $taskDirectory = Split-Path -Parent $taskProfilePath
    $taskNextChain = @($Chain) + @($taskProfilePath)
    if ($taskNode.inherits) {
        $taskParent = Resolve-TaskBambuProfile -ProfilePath (Join-Path $taskDirectory ($taskNode.inherits + '.json')) -Chain $taskNextChain
        foreach ($taskKey in $taskParent.Keys) { $taskMerged[$taskKey] = $taskParent[$taskKey] }
    }
    foreach ($taskInclude in @($taskNode.include)) {
        if ($taskInclude) {
            $taskIncluded = Resolve-TaskBambuProfile -ProfilePath (Join-Path $taskDirectory ($taskInclude + '.json')) -Chain $taskNextChain
            foreach ($taskKey in $taskIncluded.Keys) { $taskMerged[$taskKey] = $taskIncluded[$taskKey] }
        }
    }
    foreach ($taskProperty in $taskNode.PSObject.Properties) { $taskMerged[$taskProperty.Name] = $taskProperty.Value }
    $taskMerged.Remove('inherits')
    $taskMerged.Remove('include')
    return $taskMerged
}

$taskUtf8 = New-Object System.Text.UTF8Encoding($false)
$taskFlatPaths = @{}
foreach ($taskProfile in @(
    @{Kind='machine'; Path=$taskMachine}, @{Kind='process'; Path=$taskProcess}, @{Kind='filament'; Path=$taskFilament}
)) {
    $taskFlat = Resolve-TaskBambuProfile -ProfilePath $taskProfile.Path
    $taskFlatPath = Join-Path $taskOutputPath ($taskProfile.Kind + '.full.json')
    [IO.File]::WriteAllText($taskFlatPath, ($taskFlat | ConvertTo-Json -Depth 100), $taskUtf8)
    $taskFlatPaths[$taskProfile.Kind] = $taskFlatPath
}

# Quote each filesystem argument for the Windows native process argument parser.
# This invokes slicing/export only; it does not connect to or start a printer.
$taskArguments = @(
    '--load-settings', ('"{0};{1}"' -f $taskFlatPaths.machine, $taskFlatPaths.process),
    '--load-filaments', ('"{0}"' -f $taskFlatPaths.filament),
    '--curr-bed-type', '"Textured PEI Plate"',
    '--arrange', '1', '--ensure-on-bed', '--slice', '0',
    '--export-3mf', ('"{0}"' -f $taskProjectName),
    '--outputdir', ('"{0}"' -f $taskOutputPath),
    ('"{0}"' -f $taskModelPath)
)
$taskSliceProcess = Start-Process -FilePath $taskBambuExecutable -ArgumentList $taskArguments `
    -WorkingDirectory $taskOutputPath -Wait -PassThru -WindowStyle Hidden `
    -RedirectStandardOutput $taskStandardOutput -RedirectStandardError $taskStandardErrors

if ($taskSliceProcess.ExitCode -ne 0) {
    Get-Content -LiteralPath $taskStandardOutput -Tail 60
    Get-Content -LiteralPath $taskStandardErrors -Tail 30
    throw "Bambu Studio slicing failed with exit code $($taskSliceProcess.ExitCode)."
}
$taskProjectPath = Join-Path $taskOutputPath $taskProjectName
if (-not (Test-Path -LiteralPath $taskProjectPath)) {
    throw "Bambu Studio did not produce the expected project: $taskProjectPath"
}
Write-Output "Sliced A1 mini project: $taskProjectPath"
Write-Output "Material profile: Generic $Material; 0.4 mm nozzle; 0.20 mm layers."
