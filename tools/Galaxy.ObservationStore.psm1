function Add-GEObservation {
    param([string]$Directory, $Observation)
    $ErrorActionPreference = "Stop"
    if ($Observation.SchemaVersion -ne 1) { throw "Unsupported schema." }
    if (-not $Observation.ObservationId) { throw "Missing observation ID." }
    if ($Observation.ObservationId -notmatch "^[a-fA-F0-9]{32}$") { throw "Invalid observation ID." }
    if (-not $Observation.Timestamp) { throw "Missing timestamp." }
    $null = [DateTimeOffset]::Parse($Observation.Timestamp)
    if (-not $Observation.Metric -or -not $Observation.Unit -or -not $Observation.Source) { throw "Incomplete provenance." }
    if ($Observation.PSObject.Properties.Name -notcontains "Value") { throw "Missing value field." }
    $null = New-Item -ItemType Directory -Path $Directory -Force
    $Path = Join-Path $Directory ($Observation.ObservationId + ".json")
    $Json = ConvertTo-Json -InputObject $Observation -Depth 15 -Compress
    if (Test-Path -LiteralPath $Path) {
        $Existing = Get-GEObservation -Path $Path
        if ($Existing.PayloadJson -cne $Json) { throw "Conflicting duplicate observation." }
        return $Path
    }
    $Sha = [Security.Cryptography.SHA256]::Create()
    try {
        $Bytes = [Text.Encoding]::UTF8.GetBytes($Json)
        $Hash = [BitConverter]::ToString($Sha.ComputeHash($Bytes)).Replace("-", "")
    } finally { $Sha.Dispose() }
    $Envelope = [ordered]@{ EnvelopeVersion = 1; SHA256 = $Hash; PayloadJson = $Json }
    $Temp = $Path + "." + [guid]::NewGuid().ToString("N") + ".tmp"
    ConvertTo-Json -InputObject $Envelope -Depth 5 | Set-Content -LiteralPath $Temp -Encoding UTF8
    $null = Get-GEObservation -Path $Temp
    [IO.File]::Move($Temp, $Path)
    $null = Get-GEObservation -Path $Path
    return $Path
}

function Get-GEObservation {
    param([string]$Path)
    $ErrorActionPreference = "Stop"
    $Envelope = Get-Content -LiteralPath $Path -Raw | ConvertFrom-Json
    if ($Envelope.EnvelopeVersion -ne 1) { throw "Invalid envelope." }
    $Sha = [Security.Cryptography.SHA256]::Create()
    try {
        $Bytes = [Text.Encoding]::UTF8.GetBytes([string]$Envelope.PayloadJson)
        $Actual = [BitConverter]::ToString($Sha.ComputeHash($Bytes)).Replace("-", "")
    } finally { $Sha.Dispose() }
    if ($Actual -ne $Envelope.SHA256) { throw "Observation integrity failure." }
    $Record = $Envelope.PayloadJson | ConvertFrom-Json
    [PSCustomObject]@{ Record = $Record; PayloadJson = $Envelope.PayloadJson; SHA256 = $Actual }
}

function Get-GEObservationHistory {
    param([string]$Directory, [string]$Metric)
    if (-not (Test-Path -LiteralPath $Directory)) { return }
    foreach ($File in (Get-ChildItem -LiteralPath $Directory -Filter "*.json" -File)) {
        $Item = Get-GEObservation -Path $File.FullName
        if (-not $Metric -or $Item.Record.Metric -eq $Metric) { $Item.Record }
    }
}

Export-ModuleMember -Function Add-GEObservation, Get-GEObservation, Get-GEObservationHistory
