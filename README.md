# 📻 Martin's Radio Mixer v6.6 (Nederlandse Radio × Spotify Premium × 🔊 Sonos)

Een 100% standalone retro-webapp (ook te installeren als PWA-app) met **12 Nederlandse radiozenders** (standaard **NPO Radio 2** met **⏪ 6s vooruitluister-buffer** zodat hij **vóór het Ster-pingeltje** al knipt + **ingebouwde NPO Ster Start- & Eind-pingel** + live albumhoes & DJ-naam), **🔊 1-klik Sonos koppeling** (incl. ingebouwde Windows-installer), **🔇 micro-stilte spot-detector**, **ICY Sync-vertraging**, **6 schakelbare retro-thema's** (waaronder een **🚂 Victoriaans Treinstation** met grote live werkende stationsklok & stoomlocomotieven, **⚡ Winamp Classic 1999** en een vloeiende **1955 Wurlitzer Jukebox**!), **⛶ Volledig scherm** (`F`) en **Spotify Premium**-koppeling (inclusief **♡ radio-plaat opslaan**, **⏭ skip radio-plaat**, **⏮/⏭ Spotify overslaan** en **Liked Songs**).

---

## Wat zit erin?
- **🔔 100% Puur Audio NPO Ster Start- & Eind-pingel (2D-ZNCC v6.1) + ⚡ Anti-Drift:**
  - **Werkt direct uit de doos zonder ICY-afhankelijkheid** op NPO Radio 2, 3FM, Radio 1 en Radio 5! ICY wordt alleen nog gebruikt voor titel/hoes op het scherm — alle schakelmomenten komen 100% rechtstreeks uit de echte audiostream.
  - **Zuiver gescheiden Ster START (3,7s) & Ster EIND (3,0s):** dubbel blind geverifieerd over meerdere dagen — **90–92%** op Ster Start en **98,4–98,9%** op Ster Eind (zowel vóór het NOS Journaal als ná het nieuws richting Top 2000!) tegenover max. **25,8%** op muziek, DJ's, reclamespots en nieuws.
  - **⚡ Edge Anti-Throttle & Live-Edge Watchdog:** voorkomt met een onhoorbare keep-alive (`-90 dB`) + `currentTime`-synchronisatie + buffer-watchdog dat Chromium/Edge de gedempte radiostream tijdens Spotify ooit vertraagt of minuten laat achterlopen op live!
  - **🧪 Ingebouwde 1-klik Test-reclameblok (`74s`, v6.2):** Onder *Instellingen → Zender & Apparaten → 📜 Live Detectie-logboek* kun je op elk gewenst moment een echte 74-seconden NPO Radio 2-opname (`test-reclame.mp3`, incl. Ster Start, 33s reclame, Ster Eind en Top 2000-opener) door de volledige mixer en vooruitluister-buffer laten lopen zonder op het hele uur te wachten!
  - **🎷 Wurlitzer 1015 Neon-Glow Boog & 3D Album Kaartenflipper (v6.5):** De losse lampjes zijn vervangen door een dikke vloeiende gloeiende Wurlitzer neon-lichtbuis met zachte neon-halo en Art Deco chroom/robijn-kroon & zijgespen — plus een echt mechanisch **3D kaartenflip-systeem** dat de actuele albumhoes toont (ongeacht of **Radio** of **Spotify** speelt!) en bij elk nieuw nummer of bronwissel visueel omslaat!
  - **📰 Nieuws AAN / UIT schakelaar (v6.4):** Handig schuifje direct naast *🔊 Sonos* — zet hem **AAN** om via Ster Eind #1 strak terug te schakelen voor het NOS Journaal (en bij Ster Start #2 weer terug naar Spotify), of **UIT** om op Spotify non-stop door het nieuws én het 2e reclameblok heen te spelen tot Ster Eind #2!
  - **🎧 DJ Booth met live albumhoezen & plaatwissel-animatie (v6.3):** Beide draaitafels (Radio op ALLE zenders + Spotify) verversen direct hun middelste LP-label bij elk nieuw nummer met een vloeiende plaatwissel-animatie (toonarm omhoog → oude LP schuift eraf → nieuwe LP met verse albumhoes zakt op de spil → toonarm terug in de groef!).
  - **⛶ Auto-Fit Volledig Scherm op 1 pagina (v6.3):** Schakelt voor álle 7 stijlen (incl. DJ Booth, Treinstation, Jukebox & Winamp) automatisch naar een scherp passende 1-scherm weergave zonder scrollbar of afgesneden randen.
  - **🔇 Micro-stilte detector:** herkent op commerciële zenders zonder vaste jingle de korte spot-pauzes (`150–900 ms`) tussen reclamespotjes (3–5×/min vs. 0×/min bij muziek en nieuws).
  - Live **albumhoes, DJ-naam & Top 2000-notering** op NPO Radio 2 via de officiële NPO-feed!
- **⏭ Skip irritant radio-nummer:**
  - Eén klik op **⏭** naast het radio-nummer schakelt direct over naar Spotify en komt automatisch terug zodra de volgende plaat op de radio begint.
- **🎨 7 Retro-thema's (via strakke dropdown, elk met een eigen unieke live VU-meter!) + 📐 Mini-speler:**
  - **🪵 Walnoot Vintage (1968)** — klassieke houten radio met **warme analoge wijzermeter**
  - **🎷 Retro Jukebox (1955 Wurlitzer 1015)** — vloeiende koepelboog met doorlopende **gloeiende Wurlitzer neon-lichtbuis**, Art Deco chroom-en-robijn kroon/gespen, **3D mechanische album-kaartenflipper** (volgt live Radio & Spotify!) en een **gloeiende neon Art Deco lichtboog-VU**
  - **🎛️ Zilveren Hi-Fi (1979)** — geborsteld aluminium met **lichtblauwe dubbele stereo VFD-piekbalkmeter**
  - **🖤 Matzwart Studio** — strak en rustig met **live gouden audio-oscilloscoop + mastering dBFS-balk**
  - **⚡ Winamp Classic (1999 2.x Edition)** — gestapelde Winamp-vensters (`WINAMP`, `WINAMP PLAYLIST`, `WINAMP MIXER`), koningsblauwe selectiebalk (`#0000c6`), zilveren knoppen met groene LED-indicator, gouden ⚡ en een **live 16-bands LED Spectrum Analyzer** met zwevende piekblokjes
  - **🚂 Treinstation (Victoriaanse Stoomexpres)** — historische stationshal met glazen boogkap, klassieke stoomlocomotieven, **live kolkende `<canvas>` stoomsimulatie**, **grote verlichte stationsklok met Romeinse cijfers & bewegende rode spoorweg-secondewijzer**, en een **antieke stoomdruk-manometer (`0–12 BAR`)** als VU-meter!
  - **🌑 Alleen klok (Minimaal, v6.6)** — pikzwart scherm met rechtsboven discrete opties voor **Groot** (grote klok in het midden), **Klein** (subtiele kleine klok linksboven) of **Uit** (100% pikzwart scherm — ideaal voor OLED/TV!), plus `×` (of `Esc`) om direct terug te keren naar je vorige stijl.
  - **📐 Mini-speler** — klapt in tot één compact balkje
  - **⛶ Volledig scherm (sneltoets `F`)** — gecentreerde grootbeeldweergave voor tablet/monitor met subtiel vervagende bovenbalk en automatische scherm-wakkerhouder
- **📻 12 geverifieerde Nederlandse zenders via één strakke dropdown (standaard: NPO Radio 2):**
  - *Publieke Omroep (ICY + VU + jingle):* NPO Radio 2, NPO 3FM, NPO Radio 1, NPO Radio 5
  - *Commercieel (ICY + VU + jingle):* Radio 538, Radio 10, Sky Radio, Radio Veronica, JOE
  - *Commercieel (audio + VU / timer):* Qmusic, 100% NL, SLAM!
- **🎵 Spotify Premium integratie:**
  - **♡ Bewaar radio-plaat op Spotify:** 1 klik naast het Radio-nummer zoekt hem op en bewaart hem direct in je Spotify Liked Songs.
  - **Alle afspeellijsten + ❤️ Liked Songs + eigen playlist-link plakken.**
  - **⏮ / ⏭ knoppen** om Spotify-nummers over te slaan, plus **echt pauzeren & hervatten**.
- **🎵 Spotify Buffer-brug, 🛡️ Opstart-beveiliging (`:48–:12`) & ⏪ 6s Vooruitluister-buffer (v5.3):**
  - Altijd stiltevrij luisteren in **✨ AUTO**-modus: zowel bij **▶ START**, bij het **wisselen van radiozender**, als wanneer een stream tussendoor hapert/buffert (>2s oranje/rood), springt de mixer automatisch op Spotify tot het radiolampje weer **groen** (`Radio: Live`) én de 6s vooruitluister-buffer vol is (tenzij je handmatig op de **📻 RADIO**-override klikt).
  - **🛡️ Opstart-beveiliging rond het hele uur (`:48–:12`):** Zet je de mixer aan terwijl er mogelijk een reclameblok bezig is (tussen 12 min vóór en 12 min ná het hele uur), dan blijft hij veilig op Spotify doorspelen tot het **Ster Eind-pingeltje** wordt gehoord óf de tijd (`:12`) verstreken is.
  - De Web Audio `DelayNode` laat de jingle-herkenner 6 sec vooruitluisteren, zodat de crossfade naar Spotify al **vóór de eerste toon van het Ster-pingeltje** klaar is — en pas terugschakelt zodra het Ster Eind-pingeltje uit de buffer is gelopen.
  - Op NPO-zenders schakelt de mixer tijdens reclame **100% puur op het Ster Eind-pingeltje** terug (vroege ICY-titels breken een reclameblok dus nooit meer af; max. reclameduur staat ruim op 15 min).
  - Open het **🔊 Sonos**-venster om direct de Windows Sonos-stream te starten/stoppen of eenmalig te installeren.
  - Geavanceerde detectie-instellingen staan veilig opgeborgen achter *Instellingen → Zender & Apparaten → Geavanceerde detectie*.
