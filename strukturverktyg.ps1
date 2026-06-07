function Skapa-Struktur {
    param (
        [string]$Namn
    )

    try {
        # Kontrollerar att användaren har skrivit in ett namn
        if ([string]::IsNullOrWhiteSpace($Namn)) {
            throw "Du måste skriva ett namn."
        }

        # Skapar sökvägar till huvudmappen och undermapparna
        $huvudmapp = $Namn
        $logsMapp = Join-Path $huvudmapp "logs"
        $scriptsMapp = Join-Path $huvudmapp "scripts"
        $tempMapp = Join-Path $huvudmapp "temp"

        # Kontrollerar om huvudmappen redan finns
        if (Test-Path $huvudmapp) {
            throw "Mappen '$huvudmapp' finns redan."
        }

        # Skapar huvudmappen
        New-Item -ItemType Directory -Path $huvudmapp -ErrorAction Stop | Out-Null

        # Skapar undermapparna logs, scripts och temp
        New-Item -ItemType Directory -Path $logsMapp -ErrorAction Stop | Out-Null
        New-Item -ItemType Directory -Path $scriptsMapp -ErrorAction Stop | Out-Null
        New-Item -ItemType Directory -Path $tempMapp -ErrorAction Stop | Out-Null

        # Hämtar dagens datum till loggfilens namn
        $datum = Get-Date -Format "yyyy-MM-dd"
        $loggfil = Join-Path $logsMapp "log-$datum.txt"

        # Hämtar datum och tid till texten i loggfilen
        $datumOchTid = Get-Date -Format "yyyy-MM-dd HH:mm:ss"

        # Skriver en rad text i loggfilen
        Add-Content -Path $loggfil -Value "Struktur skapad: $datumOchTid" -ErrorAction Stop

        # Skriver ut ett meddelande om att allt gick bra
        Write-Host "Strukturen har skapats." -ForegroundColor Green
        Write-Host "Huvudmapp: $huvudmapp"
        Write-Host "Loggfil: $loggfil"
    }
    catch {
        # Visar ett felmeddelande om något går fel
        Write-Host "Ett fel uppstod:" -ForegroundColor Red
        Write-Host $_.Exception.Message -ForegroundColor Red
    }
}

# Frågar användaren efter ett namn
$namn = Read-Host "Ange namn på huvudmappen"

# Kör funktionen och skickar med namnet som användaren skrev
Skapa-Struktur -Namn $namn
