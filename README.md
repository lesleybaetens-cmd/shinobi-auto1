# Shinobi Auto Installer (Main + Child)

Dit script installeert automatisch Shinobi CCTV op Debian/Ubuntu servers.

## Gebruik
1️⃣ Upload `shinobi-auto.sh` naar jouw GitHub repository (zie hieronder).
2️⃣ Op ELKE server (main én child) voer je dit commando uit:

```bash
curl -sSL https://raw.githubusercontent.com/<jouw-gebruikersnaam>/<repo>/main/shinobi-auto.sh | sudo bash
```

Het script:
- Detecteert automatisch of het de main server is (IP 10.0.0.254)
- Installeert Shinobi
- Stelt `is_master` in voor main, en koppelt child nodes aan 10.0.0.254

## Uploaden naar GitHub
1. Log in op https://github.com
2. Klik **New repository**
   - Naam: `shinobi-auto`
   - Kies “Public”
   - Klik “Create repository”
3. Klik “Add file” → “Upload files”
4. Upload het bestand `shinobi-auto.sh` (uit dit ZIP-bestand)
5. Klik “Commit changes”

Daarna is je script beschikbaar op:
```
https://raw.githubusercontent.com/<jouw-gebruikersnaam>/shinobi-auto/main/shinobi-auto.sh
```
Vervang `<jouw-gebruikersnaam>` met je echte GitHub-gebruikersnaam.

## Installatie uitvoeren
Op je main server:
```bash
curl -sSL https://raw.githubusercontent.com/<jouw-gebruikersnaam>/shinobi-auto/main/shinobi-auto.sh | sudo bash
```

Op elke child node:
```bash
curl -sSL https://raw.githubusercontent.com/<jouw-gebruikersnaam>/shinobi-auto/main/shinobi-auto.sh | sudo bash
```
