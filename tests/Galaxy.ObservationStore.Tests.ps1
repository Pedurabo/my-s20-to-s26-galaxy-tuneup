$ModulePath = Join-Path (Split-Path $PSScriptRoot -Parent) "tools\Galaxy.ObservationStore.psm1"
Import-Module $ModulePath -Force
Describe "Galaxy Observation Store" {
    It "preserves zero and missing values" {
        $D = Join-Path $TestDrive ([guid]::NewGuid().ToString("N"))
        $O = [PSCustomObject]@{
            SchemaVersion = 1
            ObservationId = [guid]::NewGuid().ToString("N")
            Timestamp = ([DateTimeOffset]::Now).ToString("o")
            Metric = "cpu.busy"
            Unit = "percent"
            Source = "synthetic-test"
            Value = 0
        }
        $P = Add-GEObservation $D $O
        (Get-GEObservation $P).Record.Value | Should Be 0
        $O.ObservationId = [guid]::NewGuid().ToString("N")
        $O.Value = $null
        $P = Add-GEObservation $D $O
        ($null -eq (Get-GEObservation $P).Record.Value) | Should Be $true
    }
    It "handles duplicate identities and rejects conflicts" {
        $D = Join-Path $TestDrive ([guid]::NewGuid().ToString("N"))
        $O = [PSCustomObject]@{
            SchemaVersion = 1
            ObservationId = [guid]::NewGuid().ToString("N")
            Timestamp = ([DateTimeOffset]::Now).ToString("o")
            Metric = "cpu.busy"
            Unit = "percent"
            Source = "synthetic-test"
            Value = 5
        }
        $P = Add-GEObservation $D $O
        (Add-GEObservation $D $O) | Should Be $P
        $O.Value = 10
        { Add-GEObservation $D $O } | Should Throw
        @(Get-GEObservationHistory $D "cpu.busy").Count | Should Be 1
        Set-Content (Join-Path $D "interrupted.tmp") "partial"
        @(Get-GEObservationHistory $D "cpu.busy").Count | Should Be 1
    }
    It "detects corrupted payloads" {
        $D = Join-Path $TestDrive ([guid]::NewGuid().ToString("N"))
        $O = [PSCustomObject]@{
            SchemaVersion = 1
            ObservationId = [guid]::NewGuid().ToString("N")
            Timestamp = ([DateTimeOffset]::Now).ToString("o")
            Metric = "cpu.busy"
            Unit = "percent"
            Source = "synthetic-test"
            Value = 5
        }
        $P = Add-GEObservation $D $O
        $E = Get-Content $P -Raw | ConvertFrom-Json
        $E.PayloadJson += " "
        $E | ConvertTo-Json | Set-Content $P
        { Get-GEObservation $P } | Should Throw
    }
}
