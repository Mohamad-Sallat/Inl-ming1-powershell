
# PowerShell Inlämning 1

## Beskrivning

Det här skriptet frågar användaren efter ett namn på ett kundsystem eller en miljö. Sedan skapar skriptet en huvudmapp med det namnet.

Inuti huvudmappen skapas tre undermappar:

- logs
- scripts
- temp

I mappen logs skapas också en loggfil med dagens datum i filnamnet. Loggfilen innehåller information om när strukturen skapades.

## Hur man kör skriptet

För att köra skriptet öppnar man PowerShell eller terminalen i VS Code.

Först går man till mappen där skriptet finns:

```powershell
cd Inlamning1

