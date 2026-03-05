<#
.SYNOPSIS
    Tagastab juhusliku ülesande (või ülesanded) etteantud JSON andmefailist.

.DESCRIPTION
    Get-RandomTask loeb andmed JSON failist, võimaldab filtreerida teema (Topic) 
    ja raskusastme (Difficulty) järgi ning tagastab soovitud arvu juhuslikke ülesandeid. 
    Väljundit saab kuvada kas PowerShell'i objektina või puhta tekstina.

.PARAMETER Topic
    Filtreeri ülesandeid teema järgi. Lubatud väärtused: loops, functions, strings, files, OOP, arrays, objects.

.PARAMETER MinDifficulty
    Minimaalne raskusaste (vaikimisi 1).

.PARAMETER MaxDifficulty
    Maksimaalne raskusaste (vaikimisi 5).

.PARAMETER Count
    Mitu juhuslikku ülesannet tagastada (vaikimisi 1).

.PARAMETER AsText
    Kui on määratud, tagastatakse ülesande info loetava string-tekstina, mitte objektina.

.PARAMETER IncludeHint
    Kui on määratud, lisatakse väljundisse ka vihje (Hint).

.PARAMETER Path
    Tee JSON andmefailini. Vaikimisi otsib mooduli Data kaustast tasks.json faili.

.EXAMPLE
    Get-RandomTask
    Tagastab ühe juhusliku ülesande objektina.

.EXAMPLE
    Get-RandomTask -Topic "loops" -Count 2 -AsText -IncludeHint
    Tagastab 2 juhuslikku 'loops' teemalist ülesannet tekstina, sh vihjed.
#>
function Get-RandomTask {
    [CmdletBinding()]
    param (
        [ValidateSet('loops','functions','strings','files','OOP','arrays','objects')]
        [string]$Topic,

        [int]$MinDifficulty = 1,

        [int]$MaxDifficulty = 5,

        [int]$Count = 1,

        [switch]$AsText,

        [switch]$IncludeHint,

        # Vaikimisi asukoht on Public kaustast üks tase üleval ja Data kaustas
        [string]$Path = (Join-Path -Path (Split-Path -Parent $PSScriptRoot) -ChildPath "Data\tasks.json")
    )

    # 1. Loe andmed sisse
    $Tasks = Get-TaskData -Path $Path

    if (-not $Tasks) {
        return # Veateate väljastas juba Get-TaskData
    }

    # 2. Filtreeri teema (kui on määratud) ja raskusastme järgi
    if ($Topic) {
        $Tasks = $Tasks | Where-Object { $_.Topic -eq $Topic }
    }
    
    $Tasks = $Tasks | Where-Object { 
        $_.Difficulty -ge $MinDifficulty -and $_.Difficulty -le $MaxDifficulty 
    }

    if ($Tasks.Count -eq 0) {
        Write-Warning "Ühtegi sellistele kriteeriumitele vastavat ülesannet ei leitud."
        return
    }

    # 3. Vali juhuslik(ud) ülesanne/ülesanded
    $RandomTasks = $Tasks | Get-Random -Count $Count

    # 4. Väljunda vastavalt kasutaja soovile (Tekst vs Objekt, Vihjetega vs Ilma)
    foreach ($t in $RandomTasks) {
        if ($AsText) {
            $outputText = "[$($t.Topic.ToUpper()) - Raskusaste $($t.Difficulty)] $($t.Title)`n"
            $outputText += "Ülesanne: $($t.Task)`n"
            $outputText += "Eeldatav aeg: $($t.EstimatedTimeMin) min"
            
            if ($IncludeHint -and -not [string]::IsNullOrWhiteSpace($t.Hint)) {
                $outputText += "`nVihje: $($t.Hint)"
            }
            if (-not [string]::IsNullOrWhiteSpace($t.OutputExample)) {
                $outputText += "`nNäidisväljund: $($t.OutputExample)"
            }
            
            Write-Output $outputText
        } else {
            # Objektina väljastamisel eemaldame 'Hint' välja, kui kasutaja seda ei soovinud
            $properties = @('Id','Title','Topic','Difficulty','Task','OutputExample','EstimatedTimeMin','Author')
            if ($IncludeHint) {
                $properties += 'Hint'
            }
            $t | Select-Object -Property $properties
        }
    }
}