# Inlämning 1 – Strukturverktyg i PowerShell

## Beskrivning

Detta PowerShell-skript frågar användaren efter ett namn och skapar sedan en huvudmapp med det namnet.

Inuti huvudmappen skapas tre undermappar:

- logs
- scripts
- temp

I mappen logs skapas också en loggfil. Loggfilen får dagens datum i filnamnet, till exempel:
log-2026-05-27.txt

## Hur man kör strukturverktyget.

 1. Öppna PowerShell.

 2. Navigera till den mapp där skriptet finns:
    cd "C:\Sökväg\Till\Skriptet"

 3. Kör skriptet:
    .\strukturverktyg.ps1

 Om du inte vill byta katalog kan du köra skriptet med fullständig sökväg:
    & "C:\Sökväg\Till\Skriptet\strukturverktyg.ps1"

 Huvudmappen skapas i den aktuella arbetskatalogen.
 Kontrollera din aktuella katalog med:
    pwd

 Byt katalog vid behov med:
    cd "C:\Önskad\Sökväg"


## Reflektion om Inlämning 1

Det som var intressant med uppgiften var att se hur PowerShell kan användas för att skapa mappar och filer automatiskt. Det gör att man kan spara tid och slippa skapa samma struktur manuellt varje gång.

Det som var lite svårt var att förstå hur felhantering med try/catch fungerar. Jag behövde också tänka på hur jag skulle använda en funktion för att göra koden tydligare. När allt fungerade blev det lättare att förstå hur skriptet är uppbyggt.