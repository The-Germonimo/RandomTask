# RandomTask PowerShell Moodul

**RandomTask** on PowerShell moodul, mis pakub lihtsat viisi juhuslike programmeerimisülesannete pärimiseks etteantud JSON-andmebaasist. Moodul toetab teemade ja raskusastmete järgi filtreerimist ning ülesannete kuvamist nii PowerShell'i objektina kui ka loetava tekstina.

## Nõuded
- Töötab nii PowerShell 5.1 kui ka PowerShell 7 (Core) keskkonnas.

## Paigaldamine
1. Kopeeri (või klooni) `RandomTask` kaust oma PowerShell'i moodulite kausta, näiteks:
   - **PS5.1**: `C:\Users\<Kasutaja>\Documents\WindowsPowerShell\Modules\RandomTask`
   - **PS7**: `C:\Users\<Kasutaja>\Documents\PowerShell\Modules\RandomTask`
2. Impordi moodul käsuga:
   ```powershell
   Import-Module RandomTask