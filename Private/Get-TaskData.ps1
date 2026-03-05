function Get-TaskData {
    param(
        [Parameter(Mandatory=$true)]
        [string]$Path
    )

    if (-not (Test-Path -Path $Path)) {
        Write-Error "Andmefaili ei leitud asukohast: $Path"
        return $null
    }

    # Loeme faili sisu
    $jsonContent = Get-Content -Path $Path -Raw
    $rawTasks = $jsonContent | ConvertFrom-Json

    # Ühtlustame iga ülesande läbi Normalize-Task funktsiooni
    $normalizedTasks = foreach ($task in $rawTasks) {
        Normalize-Task -TaskObject $task
    }

    return $normalizedTasks
}