# Laeme sisse kõik Private (abifunktsioonid) skriptid
$privateFiles = Get-ChildItem -Path (Join-Path -Path $PSScriptRoot -ChildPath "Private") -Filter "*.ps1"
foreach ($file in $privateFiles) {
    . $file.FullName
}

# Laeme sisse kõik Public (kasutajale suunatud) skriptid
$publicFiles = Get-ChildItem -Path (Join-Path -Path $PSScriptRoot -ChildPath "Public") -Filter "*.ps1"
foreach ($file in $publicFiles) {
    . $file.FullName
}