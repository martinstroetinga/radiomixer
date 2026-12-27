# 📻 Martin's Radio Mixer v3.3 (Nederlandse Radio × Spotify Premium)

Een 100% standalone retro-webapp (ook te installeren als PWA-app) met **12 Nederlandse radiozenders** (standaard **NPO Radio 2**), **Spotify Premium**-koppeling (inclusief nummers overslaan & echt pauzeren), en **automatisch terugschakelen voor het nieuws**.

---

## Wat zit erin?
- **12 geverifieerde Nederlandse zenders via één strakke dropdown (standaard: NPO Radio 2):**
  - *Publieke Omroep (ICY + VU + jingle):* NPO Radio 2, NPO 3FM, NPO Radio 1, NPO Radio 5
  - *Commercieel (ICY + VU + jingle):* Radio 538, Radio 10, Sky Radio, Radio Veronica, JOE
  - *Commercieel (audio + VU / timer):* Qmusic, 100% NL, SLAM!
  - Plus eigen HTTPS stream-URL.
- **🎵 Spotify Premium integratie:**
  - Vloeiende crossfade naar jouw eigen Spotify-afspeellijst en **echt pauzeren/hervatten** op exact dezelfde seconde.
  - **⏮ / ⏭ knoppen** direct op het Spotify-kaartje om een nummer over te slaan als je het zat bent.
  - Werkt zowel direct in de browser (PC/Mac) als via Spotify Connect (telefoon/speaker).
- **📰 Automatisch terug voor het nieuws (standaard AAN):**
  - Schakelt om **`:59:55`** (5 seconden vóór het hele uur) automatisch terug naar de radio voor het NOS Journaal / ANP Nieuws (duur instelbaar, standaard 2,8 min) — en optioneel ook om **`:29:55`** voor het halve-uur nieuws!
- **3-laags reclamedetectie:** live ICY-metadata (*Nu op de radio*), per-zender **reclame-jingle herkenner** (*Leer start-pingel / eind-pingel*), en instelbare reclamevensters + snelle **⚡ RECLAME!**-knop.

---

## Eenmalig Spotify Premium koppelen (2 minuten)
1. Ga naar het [Spotify Developer Dashboard](https://developer.spotify.com/dashboard) → **Create app**.
2. Plak als **Redirect URI** exact:
   `https://martinstroetinga.github.io/radiomixer/`
   en vink **Web API** + **Web Playback SDK** aan.
3. Kopieer je **Client ID** *(niet de Client Secret)* in de mixer onder **Instellingen → Spotify** en klik op **Inloggen met Spotify**.
