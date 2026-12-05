# Slice every CL-1 print-orientation STL with the shared A1 mini helper.
# Run from the repository root in PowerShell:
#   .\models\claude-opus-5-5-high\runs\20261205T072848Z-0e1409\scripts\slice_all.ps1
# Slicing/export only. Does not connect to or start a printer.
$ErrorActionPreference = 'Stop'
$runRoot = 'models/claude-opus-5-5-high/runs/20261205T072848Z-0e1409'
$parts = @('cl1_body_print', 'cl1_cam_ring_print', 'cl1_shutter_print')
$materials = @('PETG', 'PLA')
$summary = @()
foreach ($m in $materials) {
    foreach ($p in $parts) {
        $out = "$runRoot/slicing/$($m.ToLower())/$p"
        $t0 = Get-Date
        & .\engineering\slice-a1-mini.ps1 -Model "$runRoot/exports/$p.stl" -OutputDirectory $out -Material $m
        $code = $LASTEXITCODE
        $summary += [pscustomobject]@{ material = $m; part = $p; exit = $code; seconds = [math]::Round(((Get-Date) - $t0).TotalSeconds, 1); out = $out }
    }
}
$summary | ConvertTo-Json | Set-Content -Encoding utf8 "$runRoot/slicing/slice_runs.json"
$summary | Format-Table -AutoSize
