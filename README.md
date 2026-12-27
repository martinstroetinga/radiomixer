# 📻 Martin's Radio Mixer v3.2 (Nederlandse Radio × Reclamevrije Muziek)

Een 100% standalone retro-webapp (ook te installeren als PWA-app) met **12 Nederlandse radiozenders** (standaard **NPO Radio 2**), **4 keuzes voor muziek tijdens reclame** (waarvan 3 helemaal gratis & zonder inloggen!), en **automatisch terugschakelen voor het nieuws**.

---

## Wat zit erin?
- **12 geverifieerde Nederlandse zenders (standaard: NPO Radio 2):**
  - *Publieke Omroep (ICY + VU + jingle):* NPO Radio 2, NPO 3FM, NPO Radio 1, NPO Radio 5
  - *Commercieel (ICY + VU + jingle):* Radio 538, Radio 10, Sky Radio, Radio Veronica, JOE
  - *Commercieel (audio + VU / timer):* Qmusic, 100% NL, SLAM!
  - Plus eigen HTTPS stream-URL.
- **📰 Automatisch terug voor het nieuws (standaard AAN):**
  - Schakelt om **`:59:55`** (5 seconden vóór het hele uur) automatisch terug naar de radio voor het NOS Journaal / ANP Nieuws (duur instelbaar, standaard 2,8 min) — en optioneel ook om **`:29:55`** voor het halve-uur nieuws!
  - Komt er ná het nieuws nog een kort reclameblokje, dan schakelt de mixer daarna gewoon nog even terug naar je muziek tot het eerste liedje begint.
- **4 keuzes voor muziek tijdens reclame:**
  1. **🎶 Non-Stop Muziekzender *(standaard — 0 inlog, 0 Client ID, werkt direct voor iedereen!)*:** Radio 10 Non-Stop, 60's & 70's, 80's, 90's of Sky Radio 80's.
  2. **🎬 YouTube Afspeellijst *(0 inlog, 0 Client ID, 100% gratis, écht pauzeren & hervatten!)*:** plak een YouTube-playlist link en ga bij elk reclameblok exact verder waar je gebleven was.
  3. **📁 Eigen MP3's *(0 inlog, 100% reclamevrij, écht pauzeren & hervatten!)*:** kies muziekbestanden van je computer of telefoon.
  4. **🎵 Spotify Premium:** jouw eigen Spotify-afspeellijsten met vloeiende crossfade en écht pauzeren/hervatten.
- **3-laags reclamedetectie:** live ICY-metadata (*Nu op de radio*), per-zender **reclame-jingle herkenner** (*Leer start-pingel / eind-pingel*), en instelbare reclamevensters + snelle **⚡ RECLAME!**-knop.

---

## Optioneel: Spotify Premium koppelen (eenmalig 2 min)
Spotify staat automatisch afspelen/pauzeren via de browser helaas alleen toe bij **Spotify Premium**-accounts via een eigen app Client ID.
1. Ga naar het [Spotify Developer Dashboard](https://developer.spotify.com/dashboard) → **Create app**.
2. Plak jouw live **Redirect URI** (kopieer-knop staat in de mixer onder *Muziek tijdens reclame → Spotify Premium*) en vink **Web API** + **Web Playback SDK** aan.
3. Kopieer je **Client ID** *(niet de Client Secret)* in de mixer (of eenmalig in `USER_DEFAULTS` in `index.html`).
4. **Tip voor familie/vrienden (tot 5 personen):** als je jouw Client ID in `USER_DEFAULTS` zet en ze toevoegt onder *User Management* in je Spotify Dashboard, hoeven zij geen eigen Client ID te maken. En iedereen met een **gratis Spotify-account** kan direct de **Non-Stop zenders**, **YouTube playlists** of **Eigen MP3's** gebruiken!
