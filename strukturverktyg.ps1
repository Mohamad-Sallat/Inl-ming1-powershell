# Funktion som skapar mappar och loggfil
function Skapa-Struktur {
    param (
        [string]$Namn
    )

    try {
        # Kontrollera att användaren har skrivit ett namn
        if ([string]::IsNullOrWhiteSpace($Namn)) {
            throw "Du måste skriva ett namn."
        }

        # Skapa huvudmappen
        New-Item -ItemType Directory -Path $Namn -ErrorAction Stop | Out-Null

        # Skapa undermapparna logs, scripts och temp
        New-Item -ItemType Directory -Path "$Namn\logs" -ErrorAction Stop | Out-Null
        New-Item -ItemType Directory -Path "$Namn\scripts" -ErrorAction Stop | Out-Null
        New-Item -ItemType Directory -Path "$Namn\temp" -ErrorAction Stop | Out-Null

        # Skapa dagens datum till loggfilens namn
        $datum = Get-Date -Format "yyyy-MM-dd"
        $loggfil = "$Namn\logs\log-$datum.txt"

        # Skriv text i loggfilen
        $tid = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
        "Struktur skapad: $tid" | Out-File -FilePath $loggfil -Encoding UTF8

        Write-Host "Strukturen skapades utan problem." -ForegroundColor Green
    }
    catch {
        # Om något går fel visas felmeddelande
        Write-Host "Ett fel uppstod: $($_.Exception.Message)" -ForegroundColor Red
    }
}

# Fråga användaren efter namn
$namn = Read-Host "Skriv namn på kundsystem eller miljö"

# Kör funktionen
Skapa-Struktur -Namn $namn

