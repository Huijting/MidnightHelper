# Prikbord voor de site-chat (`docs/SITE_SEIN.md`)

**De bouwchat schrijft hier, de site-chat leest het bij elke start.** Nieuwste regel bovenaan. Eén schrijver: de site-chat
verandert dit bestand niet; vragen van de site-chat staan in hún repo (`drafts/BOUW_VRAAG.md`). Afspraak uit
`docs/PLAN_WERKWIJZE_2026-11-10.md` deel 5 (Rob 10 nov 2026: "het klopt allemaal, volgorde is goed").

Per regel deze velden (de site-chat vroeg om precies deze):

```
## <datum> — <korte naam>
- Tag + commit:   v… / <hash>   (of: geen tag)
- Status:         alleen op main / getagd / staat op CurseForge
- Mag op de site: ja / nee      (+ Robs go, letterlijk, als die er is)
- Speler ziet:    één of twee zinnen
- Knoplabels:     als Locales-sleutel, niet overgetypt
- Commando's:     /mh …
- Spel:           Midnight / Forever / allebei
```

**Status kent precies drie woorden, overal hetzelfde:**

1. **alleen op main** — gebouwd, niet uit. Spelers hebben het nog niet.
2. **getagd** — de release loopt (tag gezet, upload bezig).
3. **staat op CurseForge** — spelers hebben het. **Alleen dan** mag de site het als "nieuw" melden.

Een regel gaat van stand naar stand doordat de bouwchat hem bijwerkt (bij de tag, en als de CurseForge-API het bestand
toont). "Getest" is geen stand: wat Rob in het spel testte, staat in "Speler ziet" als *(getest door Rob)*.

📌 **Drie vensters staan nagebouwd op de homepage van de site** (site-chat 23 dec 2026, site-commit cf8da211, teksten uit
v6.0.0): This Week (Midnight), Now (Forever) en de bazenkaart (Forever). Verandert een release zo'n venster of de tekst
erin, zet dan in de regel hieronder "homepage-voorbeeld aanpassen". Voor de bazenkaart speelt dat al: de baastips en de
dropteller van 23 dec staan op main en zitten niet in v6.0.0.

---

## 2 jan 2027 — Do this now: een zichtbare knop per regel
- Tag + commit:   geen tag
- Status:         alleen op main
- Mag op de site: nee
- Speler ziet:    In de korte stand van Do this now heeft elke regel waar MH iets voor je kan doen een knop. In de volle stand staat er achter sommige regels een klikbaar woord. Nog niet getest door Rob.
- Knoplabels:     `HOME_FOREVER_BTN_GO`, `FCQ_BTN`, `FZONE_BTN`, `FQDB_BTN_TURNIN`
- Commando's:     /mh donow, /mh donow short on, /mh donow check
- Spel:           Forever

## 2 jan 2027 — Druid: Travel Form en Dire Bear Form in de lijst met class quests
- Tag + commit:   geen tag
- Status:         alleen op main
- Mag op de site: nee
- Speler ziet:    In de lijst met class quests van de Druid staan nu ook Travel Form (30) en Dire Bear Form (40), met de uitleg dat je ze bij je trainer leert. Ze tellen niet mee als quest. Nog niet getest door Rob.
- Knoplabels:     `FOV_TAB_CQ`, `FOV_CHIP_TRAINER`
- Commando's:     /mh classquest
- Spel:           Forever

## 2 jan 2027 — proc-plaatje: een groot icoon zolang je een proc hebt
- Tag + commit:   geen tag
- Status:         alleen op main
- Mag op de site: nee
- Speler ziet:    Staat standaard uit. Zet je het aan, dan zie je een groot icoon met de seconden eronder zolang je een proc hebt, ook in een gevecht. Je zet het zelf neer met een voorbeeld. Nog niet getest door Rob.
- Knoplabels:     `FPROC_SW`, `FPROC_MOVE`
- Commando's:     /mh proc, /mh proc on, /mh proc off, /mh proc move, /mh proc reset
- Spel:           Forever

## 2 jan 2027 — in Forever heet de addon op meer plekken "Midnight Helper Forever"
- Tag + commit:   geen tag
- Status:         alleen op main
- Mag op de site: nee
- Speler ziet:    De naam "Midnight Helper Forever" boven het grote venster, op de minimapknop, in Options > AddOns en in het toetsenmenu. Het regeltje "for WoW Forever" onder de titel is weg. Let op na de release: schermfoto's van het grote venster tonen dan nog de oude titel.
- Knoplabels:     `HOME_FOREVER_TITLE`
- Commando's:     geen
- Spel:           Forever

## 2 jan 2027 — Do this now: "Nothing urgent" als er alleen nog tips staan
- Tag + commit:   geen tag
- Status:         alleen op main
- Mag op de site: nee
- Speler ziet:    Heb je geen taak maar nog wel tips, dan staat erboven "Nothing urgent" in plaats van "All caught up".
- Knoplabels:     `FDONOW_HEAD_TIPS`, `FDONOW_HEAD_DONE`
- Commando's:     /mh donow
- Spel:           Forever

## 2 jan 2027 — kant-en-klaar Midnight Helper-tabblad in Twinmap
- Tag + commit:   geen tag
- Status:         alleen op main
- Mag op de site: nee
- Speler ziet:    Heeft hij de addon Twinmap, dan kan hij daar met één klik een tabblad van MH toevoegen: de kaart, met "Do this now", "What to press" en "Next boss" ernaast. "Do this now" is nu ook een los paneel. In Twinmap heten de addon en het tabblad "Midnight Helper Forever".
- Knoplabels:     FDONOW_TITLE, FORDER_BTN, FTWIN_BOSS_TITLE (toevoegen gaat in Twinmap zelf)
- Commando's:     /mh twinmap (diagnose)
- Spel:           Forever

## 1 jan 2027 — class quests: duidelijkere questteksten (deel 3, Rogue en Paladin)
- Tag + commit:   geen tag
- Status:         alleen op main
- Mag op de site: nee
- Speler ziet:    Bij class quests van Rogue en Paladin staat beter wat je moet doen en waar je op moet letten. Scholomance, The Horn of Xelthos en The Eye of Bhossca staan in losse stappen. Voor de Scourgestones zegt MH dat je eerst de Argent Dawn Commission nodig hebt.
- Knoplabels:     geen
- Commando's:     /mh classquest
- Spel:           Forever

## 1 jan 2027 — class quests: duidelijkere questteksten (deel 2)
- Tag + commit:   geen tag
- Status:         alleen op main
- Mag op de site: nee
- Speler ziet:    Bij class quests van Druid, Hunter, Mage, Shaman, Warlock en Warrior staat beter wat je moet doen en waar je op moet letten. Het ritueel voor de Dreadsteed staat in vijf losse stappen. Bij temmen staat een tip.
- Knoplabels:     geen
- Commando's:     /mh classquest
- Spel:           Forever

## 1 jan 2027 — class quests: meer levels, betere pijlen, controle vooraf
- Tag + commit:   geen tag
- Status:         alleen op main
- Mag op de site: nee
- Speler ziet:    Bij meer class quests zegt MH of de vijanden te sterk zijn. Drie pijlen wijzen naar een andere plek. Bij de Charger en de Dreadsteed zegt MH vooraf wat je mee moet nemen (goud, biscuits, potions).
- Knoplabels:     geen
- Commando's:     /mh classquest
- Spel:           Forever

## 1 jan 2027 — regels over rijden in losse regels
- Tag + commit:   geen tag
- Status:         alleen op main
- Mag op de site: nee
- Speler ziet:    De uitleg over leren rijden in "Do this now" staat in losse regels: wat je doet, waar, wat het kost en wat gratis is.
- Knoplabels:     geen
- Commando's:     /mh donow
- Spel:           Forever

## 1 jan 2027 — class quests: tooltip, knoppen en teksten netjes
- Tag + commit:   geen tag
- Status:         alleen op main
- Mag op de site: nee
- Speler ziet:    De uitleg van je class quest in "Do this now" staat in losse regels: wat je doet, hoever je bent, een waarschuwing en de plaats. Sla je class quests over, dan noemt MH alle spells die je mist.
- Knoplabels:     FCQ_BTN, FCQ_PARK_BTN, FCQ_SKIP_BTN
- Commando's:     /mh classquest
- Spel:           Forever

## 1 jan 2027 — class quests helemaal overslaan
- Tag + commit:   geen tag
- Status:         alleen op main
- Mag op de site: nee
- Speler ziet:    Geen zin in class quests? Met één klik zet je ze allemaal uit voor dit character. MH zegt welke spells je dan mist, en je zet ze zo weer aan.
- Knoplabels:     FCQ_SKIP_BTN, FCQ_SKIP_SW, FCQ_SKIP_ON_BTN, FOV_CHIP_OFF
- Commando's:     /mh classquest
- Spel:           Forever

## 1 jan 2027 — class quests: te sterke vijanden en "Nu niet"
- Tag + commit:   geen tag
- Status:         alleen op main
- Mag op de site: nee
- Speler ziet:    Zijn de vijanden van je class quest te sterk voor je level, dan zegt MH dat, met het level waarop je terug kunt komen. Met "Not now" zet je een class quest weg; in het overzicht zet je hem terug.
- Knoplabels:     FCQ_PARK_BTN, FCQ_PARK_BACK_BTN, FOV_CHIP_PARKED
- Commando's:     /mh classquest
- Spel:           Forever

## 1 jan 2027 — class-questkaartje toont de beloning
- Tag + commit:   geen tag
- Status:         alleen op main
- Mag op de site: nee
- Speler ziet:    Het kaartje van je class quest toont een plaatje van wat je krijgt. Ga er met je muis op staan voor de cijfers, en of het beter is dan wat je draagt.
- Knoplabels:     FCQ_RW_ONE, FCQ_RW_CHOOSE, FCQ_RW_ALSO, FCQ_RW_UNSURE
- Commando's:     /mh classquest
- Spel:           Forever

## 31 dec 2026 — infobalk: XP van klare quests en rested XP
- Tag + commit:   geen tag
- Status:         alleen op main
- Mag op de site: nee
- Speler ziet:    Achter het level op de infobalk staat hoeveel XP de quests geven die je alleen nog hoeft in te leveren, en je rested XP. Wijs het level aan voor de lijst per quest. (Quest-XP getest door Rob in Forever; rested en Midnight nog niet.)
- Knoplabels:     INFOBAR_P_QUESTS, INFOBAR_P_RESTED
- Commando's:     /mh infobar
- Spel:           allebei

## 31 dec 2026 — goud per uur
- Tag + commit:   geen tag
- Status:         alleen op main
- Mag op de site: nee
- Speler ziet:    Een klein venster met een stopwatch voor je goud: tijd, verdiend, uitgegeven en goud per uur (na 5 minuten). Loot, questgeld en verkoop bij een handelaar tellen; post, ruilen en banken niet. Uit tot je hem zelf opent en start. Ben je AFK, dan staat de klok stil. (Deels getest door Rob; de AFK-pauze nog niet.)
- Knoplabels:     GOLDRATE_TITLE, GOLDRATE_START, GOLDRATE_STOP
- Commando's:     /mh gold
- Spel:           allebei

## 31 dec 2026 — pagina "Level 60, now what?"
- Tag + commit:   geen tag
- Status:         alleen op main
- Mag op de site: nee
- Speler ziet:    Een pagina in het overzicht, onder Characters, met acht stappen voor wie net level 60 is: wat je eerst doet, waarom, en een knop erheen. Op 60 wijst een tip in Do this now er één keer op. (Deels getest door Rob.)
                  Ook rechtgezet, noemt de site dit, kijk het dan na: Stamina geeft 15 health per punt, maar de eerste 20 punten geven er maar 1; gear voor Undermine Reals kost meestal 50 tot 125 (was 75 tot 125).
- Knoplabels:     FL60_TAB, FL60_BTN
- Commando's:     geen voor spelers (`/mh level60` is een controle van ons)
- Spel:           Forever

## 31 dec 2026 — nakijken of het zetten van een routepijl lukt (onder de motorkap)
- Tag + commit:   geen tag
- Status:         alleen op main
- Mag op de site: nee
- Speler ziet:    Niets nieuws op het scherm. `/mh arrow` zegt nu ook of het spel de speld aannam. (Nog niet getest door Rob.)
- Knoplabels:     geen
- Commando's:     `/mh arrow`
- Spel:           allebei

## 30 dec 2026 — Codex- en curio-paneel sluiten geen andere vensters meer (herstel)
- Tag + commit:   geen tag
- Status:         alleen op main
- Mag op de site: nee
- Speler ziet:    Open je de Corrosive Codex of het curio-venster van Valeera, dan blijven je andere Midnight Helper-vensters open. (Nog niet getest door Rob.)
- Knoplabels:     geen
- Commando's:     geen
- Spel:           Midnight

## 30 dec 2026 — enchantvenster vast aan het karakterscherm (herstel)
- Tag + commit:   geen tag
- Status:         alleen op main
- Mag op de site: nee
- Speler ziet:    Het venster "Gear check: enchants" blijft naast je karakterscherm staan, ook na slepen. Je karakterscherm openen sluit geen andere Midnight Helper-vensters meer. (Nog niet getest door Rob.)
- Knoplabels:     `FENCH_TITLE`
- Commando's:     `/mh enchant`
- Spel:           Forever

## 30 dec 2026 — 6.3.0 (korte versie Do this now, oordeel bij dobbelen, reservekopie van je toetsen)
- Tag + commit:   v6.3.0 / adc6f4a
- Status:         staat op CurseForge (GEMETEN 30 dec 2026, 22:36, CurseForge-API mods/1528577/files: MidnightHelper-v6.3.0.zip id 10750242, 21:28:41 UTC (12.0.7-12.1.7) en MidnightHelper-v6.3.0-forever.zip id 10750275, 21:30:44 UTC (1.60.1), allebei releaseType 1 en status 4; release-actie run 52843158008 groen; GitHub-release heeft beide zips; Wago heeft beide, stable)
- Mag op de site: ja (Robs go, letterlijk, via Sparring 30-12: "go")
- Speler ziet:    Zie `RELEASE_NOTES.md` (= `docs/CURSEFORGE_6.3.0.md`). Alle regels van 28 dec (dobbelvenster en Smart Buff) t/m 30 dec hieronder zitten erin.
- Knoplabels:     zie de regels hieronder
- Commando's:     /mh backup, /mh donow short on|off
- Spel:           allebei
- Let op: na de update het spel herstarten (nieuwe bestanden). **homepage-voorbeeld nakijken**: This Week (Midnight) heeft een nieuwe kaart "Before Season 3 starts" en een kortere Season 2-kaart. Now (Forever) kan een eettip tonen.

## 30 dec 2026 — Rogue: eerste aanval na Stealth per richting
- Tag + commit:   v6.3.0
- Status:         staat op CurseForge (zie de regel 6.3.0 bovenaan)
- Mag op de site: ja
- Speler ziet:    In What to press staat na Stealth de aanval die bij je richting past: Assassination met een dagger Ambush (vanaf 18), Combat Cheap Shot (vanaf 26), anders Garrote. Een regel zegt wanneer een andere beter is. (Nog niet getest door Rob.)
- Knoplabels:     geen
- Commando's:     geen
- Spel:           Forever

## 30 dec 2026 — korte versie van Do this now
- Tag + commit:   v6.3.0
- Status:         staat op CurseForge (zie de regel 6.3.0 bovenaan)
- Mag op de site: ja
- Speler ziet:    Do this now heeft een korte versie: de 3 belangrijkste punten in grotere letters, met een icoon. De rest staat achter "+ N more". Staat standaard uit; aanzetten met het tandwieltje of in Settings. Met de addon QuestieDB staan ook quests erin die je kunt inleveren waar je bent. (Venster gezien door Rob: "Dit ziet er goed uit, netjes zo."; de inleverregel getest door Rob: "ja getest en het werkt".)
- Knoplabels:     `FDONOW_SHORT`, `SET_FOREVER_DONOW_SHORT_TITLE`
- Commando's:     `/mh donow short on|off`
- Spel:           Forever

## 30 dec 2026 — scrollknop voor de Mage
- Tag + commit:   v6.3.0
- Status:         staat op CurseForge (zie de regel 6.3.0 bovenaan)
- Mag op de site: ja
- Speler ziet:    Heeft een Mage onvertaalde scrolls in de tas, dan verschijnen die op het grote icoon voor ontbrekende buffs. Eén klik vertaalt één scroll. Uit te zetten in Settings of met rechtsklik. (Klik getest door Rob.)
- Knoplabels:     `FSCROLL_BTN_SW`
- Commando's:     `/mh scrolls`
- Spel:           Forever

## 30 dec 2026 — eetknop op het bufficoon
- Tag + commit:   v6.3.0
- Status:         staat op CurseForge (zie de regel 6.3.0 bovenaan)
- Mag op de site: ja
- Speler ziet:    Heb je geen Well Fed en wel eten dat 5% meer XP van kills geeft, dan verschijnt dat eten op het grote icoon voor ontbrekende buffs. Klik erop om te eten. Uit te zetten in Settings of met rechtsklik. (Knop en klik gezien door Rob.)
- Knoplabels:     `FFOOD_BTN_SW`
- Commando's:     `/mh food`
- Spel:           Forever

## 30 dec 2026 — tip "eet iets, meer XP"
- Tag + commit:   v6.3.0
- Status:         staat op CurseForge (zie de regel 6.3.0 bovenaan)
- Mag op de site: ja
- Speler ziet:    In Do this now staat een tip als je geen Well Fed hebt en er eten in je tassen zit dat 5% meer XP van kills geeft. De tip noemt het eten. (Tip gezien door Rob.)
- Knoplabels:     geen
- Commando's:     geen
- Spel:           Forever

## 30 dec 2026 — kaart "Season 2: still to unlock"
- Tag + commit:   v6.3.0
- Status:         staat op CurseForge (zie de regel 6.3.0 bovenaan)
- Mag op de site: ja
- Speler ziet:    De kaart "Get ready for Season 2" op This Week is korter geworden: alleen nog de twee quests die je moet doen om Season 2 te openen. Heb je ze af, dan is de kaart weg. (Nog niet getest door Rob.)
- Knoplabels:     Got it — hide
- Commando's:     geen
- Spel:           Midnight

## 30 dec 2026 — uitleg over raidbuit
- Tag + commit:   v6.3.0
- Status:         staat op CurseForge (zie de regel 6.3.0 bovenaan)
- Mag op de site: ja
- Speler ziet:    What is what heeft een nieuw stukje: hoe de buit in je eerste raid wordt verdeeld, wat SR en HR betekenen en wat je vooraf vraagt. (Nog niet getest door Rob.)
- Knoplabels:     Show me
- Commando's:     geen
- Spel:           Forever

## 30 dec 2026 — kaart "Before Season 3 starts"
- Tag + commit:   v6.3.0
- Status:         staat op CurseForge (zie de regel 6.3.0 bovenaan)
- Mag op de site: ja
- Speler ziet:    Op This Week staat een kaart met wat je alleen in Season 2 kunt halen, met een vinkje bij wat je al hebt. Klik op een regel om het achievement te openen. Je kunt de kaart verbergen. (Nog niet getest door Rob.)
- Knoplabels:     Got it — hide
- Commando's:     /mh season show
- Spel:           Midnight

## 30 dec 2026 — Hardcore, stap 3 (Self-Found)
- Tag + commit:   v6.3.0
- Status:         staat op CurseForge (zie de regel 6.3.0 bovenaan)
- Mag op de site: ja
- Speler ziet:    Speel je Self-Found (niet ruilen, geen post van spelers, geen auction house), dan stuurt MH je niet meer naar het auction house en niet naar je andere characters. Voor alle anderen verandert niets. (Nog niet getest door Rob.)
- Knoplabels:     geen nieuwe
- Commando's:     /mh hardcore, /mh hardcore test self
- Spel:           Forever

## 30 dec 2026 — Hardcore, stap 2 (spells die iemand terugbrengen)
- Tag + commit:   v6.3.0
- Status:         staat op CurseForge (zie de regel 6.3.0 bovenaan)
- Mag op de site: ja
- Speler ziet:    Op een Hardcore-server geeft MH geen toets, macro of leeradvies voor spells die iemand terugbrengen (Druid, Priest, Shaman, Paladin, Warlock), en de uitleg zegt waarom. Had je zo'n toets van MH al, dan haalt MH hem weg en zegt dat in de chat. "Train all" slaat die spells over. Op gewone servers verandert niets. (Nog niet getest door Rob.)
- Knoplabels:     geen nieuwe
- Commando's:     geen voor spelers
- Spel:           Forever

## 30 dec 2026 — Hardcore, stap 1 (Paladin en het venster na je dood)
- Tag + commit:   v6.3.0
- Status:         staat op CurseForge (zie de regel 6.3.0 bovenaan)
- Mag op de site: ja
- Speler ziet:    Op een Hardcore-server geeft MH de Paladin geen toets voor Divine Intervention en Redemption, en het venster na je dood komt niet. Op gewone servers verandert niets. (Nog niet getest door Rob.)
- Knoplabels:     geen nieuwe; FDEATH_SW_DESC_HC (alleen op Hardcore)
- Commando's:     geen voor spelers
- Spel:           Forever

## 30 dec 2026 — Druid en Rogue: kleine aanvullingen in de uitleg
- Tag + commit:   v6.3.0
- Status:         staat op CurseForge (zie de regel 6.3.0 bovenaan)
- Mag op de site: ja
- Speler ziet:    Rogue: MH zegt pas bij beide punten in Dirty Deeds dat Garrote van voren werkt. Druid: teruggaan in je vorm kost mana, en bij MH Smart Buff staat wat hij in een dierenvorm doet. (Nog niet getest door Rob.)
- Knoplabels:     geen nieuwe; gewijzigde zinnen FHOWTO_EARLY_GARROTE_SUB_FMT en FSBUFF_SW_DESC
- Commando's:     geen
- Spel:           Forever

## 30 dec 2026 — Druid: Rake eerder in "Order now", Feral Charge beter uitgelegd
- Tag + commit:   v6.3.0
- Status:         staat op CurseForge (zie de regel 6.3.0 bovenaan)
- Mag op de site: ja
- Speler ziet:    Als kat staat Rake nu vóór Claw in de rij. Bij Feral Charge staat nu goed wat het doet: als beer staat de vijand 4 seconden vast en stopt de spell waar hij mee bezig is; als kat niet. (Nog niet getest door Rob.)
- Knoplabels:     geen nieuwe; gewijzigde zin FHOWTO_EARLY_FAR_FMT
- Commando's:     geen
- Spel:           Forever

## 30 dec 2026 — Reservekopie van je toetsen en macro's
- Tag + commit:   v6.3.0
- Status:         staat op CurseForge (zie de regel 6.3.0 bovenaan)
- Mag op de site: ja
- Speler ziet:    MH bewaart een kopie van je toetsen en macro's. Zijn er bij het inloggen ineens veel weg, dan vraagt MH of je ze terug wilt; één klik zet terug wat ontbreekt. (Nog niet getest door Rob.)
- Knoplabels:     BACKUP_TITLE, BACKUP_PUT, BACKUP_KEEP
- Commando's:     /mh backup
- Spel:           Midnight

## 30 dec 2026 — Your characters: procent in het level
- Tag + commit:   v6.3.0
- Status:         staat op CurseForge (zie de regel 6.3.0 bovenaan)
- Mag op de site: ja
- Speler ziet:    Bij elk character staat achter het level hoeveel procent hij in dat level is, bijvoorbeeld "level 33 (45%)". Een character moet daarvoor één keer inloggen. (Nog niet getest door Rob.)
- Knoplabels:     FCHARS_TITLE
- Commando's:     /mh alts
- Spel:           Forever

## 29 dec 2026 — Wapen-tooltip: waar leer je dit wapen?
- Tag + commit:   v6.3.0
- Status:         staat op CurseForge (zie de regel 6.3.0 bovenaan)
- Mag op de site: ja
- Speler ziet:    In de tooltip van een wapen dat je class kan leren maar jij nog niet kent: bij welke weapon master je het leert en in welke stad. (Nog niet getest door Rob.)
- Knoplabels:     geen
- Commando's:     /mh usedfor, /mh weapons
- Spel:           Forever

## 28 dec 2026 — MH Smart Buff kiest zelf de rank
- Tag + commit:   v6.3.0
- Status:         staat op CurseForge (zie de regel 6.3.0 bovenaan)
- Mag op de site: ja
- Speler ziet:    De macro "MH Smart Buff" (Druid, Priest, Mage) geeft een speler met een laag level de hoogste rank die op die speler werkt. In een gevecht altijd je hoogste rank.
                  Met mouseover aan doen de buff-toetsen van het toetsenblok dat ook voor de speler onder je muis: Druid Shift-X en Shift-Z, Priest en Mage Shift-X (alleen de oude indeling, niet 12 x 4).
                  (De macro werkte 16 keer in Robs log; de toetsen zijn nog niet getest. De levelgrens past bij het log, de rand is niet gemeten.)
                  Een Druid in een diervorm gaat uit de vorm voor de buff; de volgende druk zonder speler onder de muis zet hem terug in die vorm (buiten combat, tot 20 seconden erna). (Nog niet getest door Rob.)
- Knoplabels:     FSBUFF_SW (schakelaar in Quiet helpers, standaard uit)
- Commando's:     /mh smartbuff
- Spel:           Forever

## 28 dec 2026 — oordeel naast het dobbelvenster
- Tag + commit:   v6.3.0
- Status:         staat op CurseForge (zie de regel 6.3.0 bovenaan)
- Mag op de site: ja
- Speler ziet:    Dobbelt je groep om gear, dan staat naast het dobbelvenster een korte regel: beter dan wat je draagt, ongeveer gelijk, niet beter, nooit voor jouw class, of dat MH het
                  niet kan beoordelen. MH dobbelt nooit zelf. (Nog niet getest door Rob.)
- Knoplabels:     FROLL_SW (schakelaar in Quiet helpers)
- Commando's:     geen voor spelers
- Spel:           Forever

## 28 dec 2026 — 6.2.0 (pagina Talents, drie dungeon-questlijsten, kerst weg, vuurwerkgeluid)
- Tag + commit:   v6.2.0 / 57d970b
- Status:         staat op CurseForge (GEMETEN 28 dec 2026, CurseForge-API mods/1528577/files:
                  MidnightHelper-v6.2.0.zip id 10674521, 10:48:52 UTC (12.0.7-12.1.7) en MidnightHelper-v6.2.0-forever.zip
                  id 10674549, 10:51:08 UTC (1.60.1), allebei releaseType 1 en status 4, zoals 6.1.0; release-actie run
                  52278617836 groen; GitHub-release heeft beide zips)
- Mag op de site: ja zodra de status "staat op CurseForge" is (Robs go, letterlijk: "ik heb het geluid al getest en gehoord, mooi, dus bij deze een GO voor een release")
- Speler ziet:    Zie `RELEASE_NOTES.md` (= `docs/CURSEFORGE_6.2.0.md`). De regels van 24 t/m 28 dec hieronder zitten er allemaal in; wat Rob
                  wel en niet testte, staat per regel.
- Knoplabels:     zie de regels hieronder
- Commando's:     /mh talent, /mh dungeons quests
- Spel:           allebei (het meeste is Forever)
- Let op: in Forever na de update het spel herstarten (nieuw bestand); in Midnight is `/reload` genoeg. **homepage-voorbeeld nakijken**: Now
  (Forever) heeft op de startpagina links een knop Talents erbij.

## 28 dec 2026 — vuurwerkgeluid bij nieuwjaar, Druid-uitleg in How you play
- Tag + commit:   v6.2.0
- Status:         staat op CurseForge (zie de regel 6.2.0 bovenaan)
- Mag op de site: ja zodra de status "staat op CurseForge" is
- Speler ziet:    Het vuurwerk om middernacht op 31 december heeft nu drie knallen, een geluid uit het spel zelf *(gehoord door Rob, 28 dec: "mooi")*; bij een level-up blijft het stil. In Forever legt How you
                  play de Druid uit hoe je vanuit Bear, Cat of Travel Form een buff geeft en teruggaat (de schakelaar mouseover moet aan). De Druid-uitleg is niet getest in het spel.
- Knoplabels:     NEWYEAR_SW, FOV_KEYS_SW_MO
- Commando's:     /mh xmas, /mh xmas test
- Spel:           geluid allebei, Druid-uitleg alleen Forever

## 28 dec 2026 — kerstversiering weg, nieuwjaar blijft
- Tag + commit:   v6.2.0
- Status:         staat op CurseForge (zie de regel 6.2.0 bovenaan)
- Mag op de site: ja zodra de status "staat op CurseForge" is
- Speler ziet:    De kerstmuts, hulst en sneeuw staan er voortaan van 15 t/m 26 december (was t/m 2 januari). Het aftellen naar nieuwjaar en het vuurwerk op
                  31 december blijven. Noemt de site "15 dec tot 2 jan" bij de winterlook, pas dat dan aan zodra deze versie uit is. De Winter Veil-gids blijft t/m
                  2 januari. Niet getest in het spel.
- Knoplabels:     WINTER_SW, NEWYEAR_SW
- Commando's:     /mh xmas, /mh xmas test
- Spel:           allebei

## 27 dec 2026 — Forever: meer dungeonquests
- Tag + commit:   v6.2.0
- Status:         staat op CurseForge (zie de regel 6.2.0 bovenaan)
- Mag op de site: ja zodra de status "staat op CurseForge" is
- Speler ziet:    Alcaz Prison, Blackmaw Hold en The Shaper's Terrace hebben nu ook een questlijst: wie geeft de quest, waar, en welke quests je eerst
                  buiten de dungeon moet doen ("Leads to: ..."). Een paar losse quests erbij voor Razorfen Downs, Uldaman en Maraudon. *(Venster van Blackmaw gezien door Rob, 28 dec; de npc-plekken niet getest.)*
- Knoplabels:     FDQ_LEAD_FMT
- Commando's:     /mh dungeons quests
- Spel:           Forever

## 27 dec 2026 — Forever: "Do this now" aan en uit in het MH-venster
- Tag + commit:   v6.2.0
- Status:         staat op CurseForge (zie de regel 6.2.0 bovenaan)
- Mag op de site: ja zodra de status "staat op CurseForge" is
- Speler ziet:    Bij het tandwiel, onder Quiet helpers, kies je wanneer het venstertje "Do this now" er staat: auto, altijd of uit, en of het in een
                  gevecht blijft staan. Legt de site uit waar je het aanzet, noem dan ook deze plek. Niet getest in het spel.
                  Ook: de gouden rand in het talentvenster is dikker gemaakt *(getest door Rob, in testmodus; bij een echt vrij punt nog niet)*.
                  Hij staat nu ook op de talentpagina van de addon CharacterScape. Dat laatste keurde Rob op 28 dec goed, in testmodus.
- Knoplabels:     SET_FOREVER_DONOW_TITLE, SET_FOREVER_DONOW_COMBAT_TITLE, FDONOW_CHIP_AUTO, FDONOW_CHIP_ALWAYS, SET_PICKUP_CHIP_OFF
- Commando's:     /mh donow auto|always|off, /mh talent glow test
- Spel:           Forever

## 27 dec 2026 — Forever: pijlen die naast de plek wezen, hersteld
- Tag + commit:   v6.2.0
- Status:         staat op CurseForge (zie de regel 6.2.0 bovenaan)
- Mag op de site: ja zodra de status "staat op CurseForge" is
- Speler ziet:    De pijl gaat nu naar de goede plek bij twee Winter Veil-npc's in Stormwind, een klant van de Craftsman's Writs en negen rares in Eastern
                  Plaguelands, Mulgore en Redridge. Twee verkopers bij Light's Hope doen nu ook mee. Noemt de site zelf plekken van deze npc's, kijk ze dan na. De twee Winter Veil-plekken zijn in het spel gezien, de rest niet.
- Knoplabels:     geen nieuwe
- Commando's:     /mh winterveil, /mh vendor
- Spel:           Forever

## 27 dec 2026 — Forever: pagina Talents en een kaartje bij een nieuw level
- Tag + commit:   v6.2.0
- Status:         staat op CurseForge (zie de regel 6.2.0 bovenaan)
- Mag op de site: ja zodra de status "staat op CurseForge" is
- Speler ziet:    Een pagina Talents (knop op de startpagina): kies wat je wilt spelen en zie de hele talentvolgorde, met wat je hebt, wat nu komt en
                  wat later komt. Er zijn volgordes voor 26 van de 27 richtingen; Demonology Warlock heeft er nog geen (28 dec). Acht volgordes komen van classicwowforever.com
                  (Garazon, CC BY 4.0): noemt de site zo'n volgorde, dan ook naam, link en licentie. Bij een nieuw level zegt een klein kaartje waar je punt in gaat; uit te zetten in Quiet helpers. Heeft MH voor een
                  richting nog geen volgorde, dan zegt hij dat. De pagina is in het spel gezien (27 dec), het kaartje in testmodus (28 dec); bij een echt nieuw level nog niet.
- Knoplabels:     FTALENT_BTN, FTCARD_BTN, FTCARD_SW
- Commando's:     /mh talent
- Spel:           Forever

## 27 dec 2026 — Forever: twee rares erbij
- Tag + commit:   v6.2.0
- Status:         staat op CurseForge (zie de regel 6.2.0 bovenaan)
- Mag op de site: ja zodra de status "staat op CurseForge" is
- Speler ziet:    Duke Ragereaver (Eastern Plaguelands) en Dreadwhisper (Western Plaguelands) staan nu ook bij de rares. Niet getest in het spel.
- Knoplabels:     geen nieuwe
- Commando's:     geen nieuwe (zoekbalk: ragereaver)
- Spel:           Forever

## 27 dec 2026 — Forever: tip als je geen "!" ziet bij de class-questgever
- Tag + commit:   v6.2.0
- Status:         staat op CurseForge (zie de regel 6.2.0 bovenaan)
- Mag op de site: ja zodra de status "staat op CurseForge" is
- Speler ziet:    Is een class quest grijs voor je en staat het filter "Low-Level Quests" uit, dan zegt MH bij die quest dat je misschien geen
                  "!" ziet, en waar je het filter aanzet. MH zegt niet dat dit altijd de oorzaak is. Niet getest in het spel.
- Knoplabels:     FCQ_HIDDEN_FMT
- Commando's:     /mh classquest
- Spel:           Forever

## 25 dec 2026 — Forever: zes kleine dingen (alsnog opgeschreven op 27 dec)
- Tag + commit:   v6.2.0 / 53adefe, 1f542d6, 26e4a4f, 766a971, e41c6c4, 1086147
- Status:         staat op CurseForge (zie de regel 6.2.0 bovenaan)
- Mag op de site: ja zodra de status "staat op CurseForge" is
- Speler ziet:    1. Typ een stad in de zoekbalk en "Route to <stad>" staat bovenaan *(intikken getest door Rob, de klik nog niet)*.
                  2. De Winter Veil-gids noemt de cadeaus bij naam, per level (1, 10, 20 en 40).
                  3. De bazengids van City of Dalaran zegt welke sleutel je nodig hebt en van welke quest hij komt (Alliance: niet zeker).
                  4. Protection Warrior: het gear-advies zet tanken voorop (Stamina, dan Armor, dan Agility).
                  5. How you play, Druid en Warrior: de stats om te tanken zijn verbeterd (Stamina, armor, Agility).
                  6. What to press op Twinmap: Healing Potion en Healthstone hebben een plaatje en een toets.
- Knoplabels:     FOV_FIND_CITY_ROUTE_FMT, FOV_FIND_CITY_NOWAY, FWV_GIFTS, FDG_DAL_INFO_KEY, FDG_DAL_INFO_ALLY
- Commando's:     /mh winterveil, /mh bosses
- Spel:           Forever

## 24 dec 2026 — geen namen van testers meer in de uitleg
- Tag + commit:   v6.2.0
- Status:         staat op CurseForge (zie de regel 6.2.0 bovenaan)
- Mag op de site: nee, niet als nieuws. De gids-tekst op de site mag de namen nu al weglaten (Rob, letterlijk: "Ja doe maar")
- Speler ziet:    De uitleg zelf is gelijk. Weg zijn "(Rob, …)" en "(Carola, …)" in de delve-gids van The Labyrinth of Kindo'jan en
                  bij Faithbreaker Ger'lok. Bij het Details-profiel staat nu "de maker van Midnight Helper".
- Knoplabels:     geen (teksten DELVE_TIP_LABYRINTH_BOSS, CODEX_LABYRINTH_BODY, RITUAL_BOSS_GERLOK_STEPS, DETAILS_INTRO)
- Commando's:     geen
- Spel:           Midnight

## 24 dec 2026 — 6.1.0 (nieuw instellingenvenster, infobalk, veel nieuwe hulp voor Forever, kerstgroet)
- Tag + commit:   v6.1.0 / 690dc42
- Status:         staat op CurseForge (GEMETEN 24 dec 2026 08:24 UTC, CurseForge-API mods/1528577/files:
                  MidnightHelper-v6.1.0.zip id 10570321, 08:16:00 (12.0.7-12.1.7) en MidnightHelper-v6.1.0-forever.zip
                  id 10570363, 08:17:41 (1.60.1), allebei releaseType 1 en status 4, zoals 6.0.0; release-actie run
                  51543252106 groen; GitHub-release heeft beide zips)
- Mag op de site: ja zodra de status "staat op CurseForge" is (Robs go, letterlijk: "reload gedaan en wat mij betreft go !!")
- Speler ziet:    Zie `RELEASE_NOTES.md` (= `docs/CURSEFORGE_6.1.0.md`). De regels van 23 en 24 dec hieronder zitten er
                  allemaal in; wat Rob wel en niet testte, staat per regel.
- Knoplabels:     zie de regels hieronder
- Commando's:     /mh settings, /mh infobar
- Spel:           allebei
- Let op: na de update het spel herstarten (nieuwe bestanden). **homepage-voorbeeld aanpassen**: de bazenkaart (Forever)
  heeft nu verbeterde baastips en onder een baas wat er bij je eigen kills viel.

## 24 dec 2026 — tooltips op de enchantregels in de Gear check
- Tag + commit:   v6.1.0 / 690dc42
- Status:         staat op CurseForge (zie de regel 6.1.0 bovenaan)
- Mag op de site: ja zodra de status "staat op CurseForge" is
- Speler ziet:    Ga je in de Gear check naast je characterscherm met je muis over een regel, dan zie je wat die enchant doet. Mist er een, of is het niet ons advies, dan zie je welke we aanraden *(rode regel getest door Rob)*.
- Knoplabels:     CHARTIP_ADVICE, CHARTIP_ADVICE_PICK
- Commando's:     geen
- Spel:           Midnight

## 23 dec 2026 — Forever: beste stats per rol in What to press
- Tag + commit:   v6.1.0 / 690dc42
- Status:         staat op CurseForge (zie de regel 6.1.0 bovenaan)
- Mag op de site: ja zodra de status "staat op CurseForge" is (nog niet door Rob getest)
- Speler ziet:    Onder de volgorde in "What to press" staat welke stats het beste zijn voor de rol die je bekijkt. Kies je een andere rol, dan verandert de regel mee. Ook in het Twinmap-paneel.
- Knoplabels:     geen knop; de regel is FORDER_STATS_FMT
- Commando's:     /mh order why (diagnose)
- Spel:           Forever

## 23 dec 2026 — Forever Druid: buffs op voorbijgangers vanuit een vorm
- Tag + commit:   v6.1.0 / 690dc42
- Status:         staat op CurseForge (zie de regel 6.1.0 bovenaan)
- Mag op de site: ja zodra de status "staat op CurseForge" is (Rob testte 23 dec Bear, Cat en Travel, en terug: werkt)
- Speler ziet:    Met mouseover aan geef je Mark of the Wild (Shift-X) en Thorns (Shift-Z) aan iemand onder je muis, ook als je een beer, kat of reisdier bent. De volgende druk zonder iemand onder je muis zet je terug in je vorm.
- Knoplabels:     geen nieuwe (KEYGUIDE_FORMS en FBLOCK_FG_SW_DESC zijn aangevuld)
- Commando's:     /mh formbuff (diagnose)
- Spel:           Forever

## 23 dec 2026 — Forever: knoppen in de Twinmap-panelen
- Tag + commit:   v6.1.0 / 690dc42
- Status:         staat op CurseForge (zie de regel 6.1.0 bovenaan)
- Mag op de site: ja zodra de status "staat op CurseForge" is (Rob testte 23 dec de rolknoppen in What to press: werkt; de rest nog niet)
- Speler ziet:    In de panelen "What to press" en "Next boss" op je tweede scherm kies je nu zelf je rol. Kun je iets leren, dan is er een knop naar je trainer. De uitleg bij elke spell staat er helemaal.
- Knoplabels:     FTWIN_BTN_AUTO, HOME_FOREVER_BTN_GO
- Commando's:     /mh twinmap
- Spel:           Forever

## 23 dec 2026 — Forever: Tools, Alle commando's en Wat is wat in de nieuwe stijl
- Tag + commit:   v6.1.0 / 690dc42
- Status:         staat op CurseForge (zie de regel 6.1.0 bovenaan)
- Mag op de site: ja zodra de status "staat op CurseForge" is (nog niet door Rob getest)
- Speler ziet:    De pagina's Tools, Alle commando's en Wat is wat hebben nu groepen met een plaatje en kaarten, net als de instellingen. Zoeken laat per groep zien hoeveel er gevonden is. Er is niets weggehaald.
- Knoplabels:     FOV_SUB_TOOLS, FOV_G_WORLD, FOV_G_FIGHT
- Commando's:     /mh (tandwiel)
- Spel:           Forever

## 23 dec 2026 — Forever: What to press op je tweede scherm (Twinmap)
- Tag + commit:   v6.1.0 / 690dc42
- Status:         staat op CurseForge (zie de regel 6.1.0 bovenaan)
- Mag op de site: ja zodra de status "staat op CurseForge" is (Rob zag 23 dec dat het paneel werkt, met spell-plaatjes)
- Speler ziet:    Heb je Twinmap, dan kun je daar een paneel "What to press" toevoegen: je volgorde met je toetsen, wat je aan laat staan en wat je indrukt als het nodig is. In een gevecht staat het stil. Verder: de trainerlijst toont geen rangen meer van talenten die je niet hebt.
- Knoplabels:     FORDER_BTN
- Commando's:     /mh twinmap, /mh trainer
- Spel:           Forever

## 23 dec 2026 — Forever: de pagina Stille hulpjes in de stijl van het nieuwe instellingenvenster
- Tag + commit:   v6.1.0 / 690dc42
- Status:         staat op CurseForge (zie de regel 6.1.0 bovenaan)
- Mag op de site: ja zodra de status "staat op CurseForge" is (nog niet door Rob getest)
- Speler ziet:    Achter het tandwiel staan de schakelaars niet meer in één lange lijst. Er zijn groepen met een plaatje, kaarten met schuifjes en een uitlegbalk onderin. Een schakelaar die ook in de instellingen staat, gaat daar meteen mee om.
- Knoplabels:     FOV_LABEL_QUIET, FOV_Q_ALLSETTINGS, SET_RESET_BTN
- Commando's:     /mh (tandwiel), /mh settings
- Spel:           Forever

## 23 dec 2026 — delve-coach: na de dagelijkse reset geen verhaal van gisteren meer
- Tag + commit:   v6.1.0 / 690dc42
- Status:         staat op CurseForge (zie de regel 6.1.0 bovenaan)
- Mag op de site: ja zodra de status "staat op CurseForge" is (nog niet door Rob getest)
- Speler ziet:    Laat je het spel aanstaan tot na de dagelijkse reset, dan toont de delve-coach niet meer het verhaal van gisteren. Hij wacht tot de kaart het nieuwe verhaal geeft. De plek Tal'aman in Zuldazar telt niet meer als de delve Atal'Aman.
- Knoplabels:     geen
- Commando's:     geen
- Spel:           Midnight

## 23 dec 2026 — de doodskaart noemt lava, verdrinken en vallen in de taal van de speler
- Tag + commit:   v6.1.0 / 690dc42
- Status:         staat op CurseForge (zie de regel 6.1.0 bovenaan)
- Mag op de site: ja zodra de status "staat op CurseForge" is (nog niet door Rob getest)
- Speler ziet:    Met een niet-Engelse client noemt de doodskaart de oorzaak (lava, verdrinken, vuur, slijm, uitputting) met het woord uit het spel zelf, niet meer in het Engels.
- Knoplabels:     geen
- Commando's:     geen
- Spel:           Midnight

## 23 dec 2026 — delve-coach: twee verhalen erbij, en geen "Bountiful Delve" meer als verhaal
- Tag + commit:   v6.1.0 / 690dc42
- Status:         staat op CurseForge (zie de regel 6.1.0 bovenaan)
- Mag op de site: ja zodra de status "staat op CurseForge" is (nog niet door Rob getest)
- Speler ziet:    De delve-coach kent nu ook de verhalen "Basalisk Blitz" en "Why Did it Have to Be Snakes?", met de juiste eindbaas en tip. Hij noemt "Bountiful Delve" niet meer als verhaal van vandaag.
- Knoplabels:     geen
- Commando's:     geen
- Spel:           Midnight

## 23 dec 2026 — de delve-coach werkt in elke taal
- Tag + commit:   v6.1.0 / 690dc42
- Status:         staat op CurseForge (zie de regel 6.1.0 bovenaan)
- Mag op de site: ja zodra de status "staat op CurseForge" is (nog niet door Rob getest)
- Speler ziet:    Met een niet-Engelse client herkent MH nu in welke delve je staat en welk verhaal er vandaag is. In The Labyrinth of Kindo'jan gaat de pijl eerst naar de kisten in de kamer waar je staat.
- Knoplabels:     geen
- Commando's:     geen
- Spel:           Midnight

## 23 dec 2026 — cosmetics die je al hebt vallen weg, en tierset en vault in elke taal
- Tag + commit:   v6.1.0 / 690dc42
- Status:         staat op CurseForge (zie de regel 6.1.0 bovenaan)
- Mag op de site: ja zodra de status "staat op CurseForge" is (nog niet door Rob getest)
- Speler ziet:    MH biedt een cosmetic die je al verzameld hebt niet meer aan om te leren (beide spellen). Met een niet-Engelse client toont MH de bonussen van je tierset en herkent het Adventurer-gear in de Great Vault (Midnight).
- Knoplabels:     geen
- Commando's:     /mh open
- Spel:           allebei (tierset en vault alleen Midnight)

## 23 dec 2026 — openbare spullen herkend in elke taal, en enchants op de bank tellen mee
- Tag + commit:   v6.1.0 / 690dc42
- Status:         staat op CurseForge (zie de regel 6.1.0 bovenaan)
- Mag op de site: ja zodra de status "staat op CurseForge" is (nog niet door Rob getest)
- Speler ziet:    Met een niet-Engelse client biedt MH nu ook crest-zakjes, leerboeken, studie-items en cosmetics aan om te openen of te leren. In de boodschappenlijst tellen enchants, armor kits en gems op je bank mee (Midnight, alle talen).
- Knoplabels:     RAIDSHOP_IN_BANK_FMT
- Commando's:     /mh open, /mh ready
- Spel:           allebei (de boodschappenlijst alleen Midnight)

## 23 dec 2026 — boodschappenlijst zoekt in je eigen taal
- Tag + commit:   v6.1.0 / 690dc42
- Status:         staat op CurseForge (zie de regel 6.1.0 bovenaan)
- Mag op de site: ja zodra de status "staat op CurseForge" is (nog niet door Rob getest)
- Speler ziet:    De boodschappenlijst toont en zoekt enchants, armor kits en gems nu met de naam uit jouw spel, en telt de rollen die je al hebt. Alleen anders voor spelers met een niet-Engelse client.
- Knoplabels:     RAIDSHOP_TITLE, RAIDSHOP_GEAR_HEAD, RAIDSHOP_BTN_AUCTIONATOR
- Commando's:     /mh ready
- Spel:           Midnight

## 23 dec 2026 — enchantnamen in je eigen taal
- Tag + commit:   v6.1.0 / 690dc42
- Status:         staat op CurseForge (zie de regel 6.1.0 bovenaan)
- Mag op de site: ja zodra de status "staat op CurseForge" is (nog niet door Rob getest)
- Speler ziet:    De Gear check toont de naam van je enchant in de taal van je spel, zonder het slot erbij. Alleen anders voor spelers met een niet-Engelse client.
- Knoplabels:     CHARPANEL_TITLE, FENCH_TITLE
- Commando's:     /mh enchant (Forever)
- Spel:           allebei

## 23 dec 2026 — baastips van drie dungeons verbeterd
- Tag + commit:   v6.1.0 / 690dc42
- Status:         staat op CurseForge (zie de regel 6.1.0 bovenaan)
- Mag op de site: ja zodra de status "staat op CurseForge" is (nog niet door Rob getest)
- Speler ziet:    In de boss guide kloppen de tips van Gnomeregan, Razorfen Kraul en Scarlet Monastery beter: 18 regels verbeterd en 5 nieuwe, met afstanden erbij.
- Knoplabels:     FDG_TITLE
- Commando's:     /mh bosses
- Spel:           Forever

## 23 dec 2026 — kratten: hoeveel Favor, en welke kun je nu al vullen
- Tag + commit:   v6.1.0 / 690dc42
- Status:         staat op CurseForge (zie de regel 6.1.0 bovenaan)
- Mag op de site: ja zodra de status "staat op CurseForge" is (nog niet door Rob getest)
- Speler ziet:    Bij elke krat hoeveel Merchant's Favor hij oplevert. Op de pagina Vinden, bij Kratten inleveren, een lijst met de kratten die hij heeft en nu kan vullen uit tas en bank (de bank zoals hij het laatst open was), en apart de kratten waarvoor hij alleen de spullen heeft. Zonder prijzen.
- Knoplabels:     FCITY_CAT_CRATES, FCRATE_READY_FMT, FCRATE_GOODS_FMT, FCRATE_GIVES_FMT
- Commando's:     /mh vendor crates, /mh crates (diagnose)
- Spel:           Forever

## 23 dec 2026 — quests over bij een dungeon-ingang, en je eigen dropteller per baas
- Tag + commit:   v6.1.0 / 690dc42
- Status:         staat op CurseForge (zie de regel 6.1.0 bovenaan)
- Mag op de site: ja zodra de status "staat op CurseForge" is (nog niet door Rob getest)
- Speler ziet:    Bij de ingang van een dungeon één rustige melding: hoeveel quests hij er nog voor heeft, in zijn log of op te halen. Klik opent de lijst. In de boss guide staat onder een baas wat er bij zijn eigen kills viel, geteld vanaf nu, zonder dropkans.
- Knoplabels:     FDENT_TITLE, FDENT_SW, FBL_LINE_FMT
- Commando's:     /mh dungeons entrance, /mh dungeons entrance test, /mh bosses loot (diagnose)
- Spel:           Forever

## 23 dec 2026 — trainer: genoeg geld voor je volgende bezoeken, en sparen voor riding
- Tag + commit:   v6.1.0 / 690dc42
- Status:         staat op CurseForge (zie de regel 6.1.0 bovenaan)
- Mag op de site: ja zodra de status "staat op CurseForge" is (nog niet door Rob getest)
- Speler ziet:    Op de trainerpagina staat voor de volgende 3 levels met nieuwe spells wat ze kosten en of zijn geld van nu genoeg is. Plus hoeveel hij nog moet sparen voor riding, met een vinkje om dat geld apart te houden (standaard uit).
- Knoplabels:     FTRAIN_PLAN_HEAD, FTRAIN_RIDE_KEEP
- Commando's:     /mh trainer, /mh trainer check (diagnose)
- Spel:           Forever

## 23 dec 2026 — paneel "Volgende baas" op het tweede scherm van Twinmap
- Tag + commit:   v6.1.0 / 690dc42
- Status:         staat op CurseForge (zie de regel 6.1.0 bovenaan)
- Mag op de site: ja zodra de status "staat op CurseForge" is (nog niet door Rob getest)
- Speler ziet:    Heeft hij de addon Twinmap, dan kan hij daar een paneel van MH toevoegen: de volgende baas in zijn dungeon, wat die doet, een tip, een regel voor zijn rol, en welke bazen dood zijn.
- Knoplabels:     FTWIN_BOSS_TITLE (toevoegen gaat in Twinmap zelf)
- Commando's:     /mh twinmap (diagnose)
- Spel:           Forever

## 23 dec 2026 — infobalk van Midnight Helper
- Tag + commit:   v6.1.0 / 690dc42
- Status:         staat op CurseForge (zie de regel 6.1.0 bovenaan)
- Mag op de site: ja zodra de status "staat op CurseForge" is (nog niet door Rob getest)
- Speler ziet:    een klein balkje dat je zelf neerzet, met level en XP, gear, vrije tasvakjes en goud. Coördinaten, fps en ping kunnen erbij. Standaard uit. In een gevecht wordt het vaag. Klik op level = je karakter, op tasvakjes = je tas. Klik op gear = in WoW Forever de pijl naar de dichtstbijzijnde reparateur *(klikken getest door Rob in Forever en Midnight)*, in Midnight je karakter. In Midnight gaat het level op het hoogste level vanzelf van de balk *(getest door Rob)*.
- Knoplabels:     SETWIN_C_INFOBAR, SET_INFOBAR_TITLE
- Commando's:     /mh infobar
- Spel:           allebei

## 23 dec 2026 — tekst in de infobalk en losse rang-knop
- Tag + commit:   v6.1.0 / 690dc42
- Status:         staat op CurseForge (zie de regel 6.1.0 bovenaan)
- Mag op de site: ja zodra de status "staat op CurseForge" is (nog niet door Rob getest)
- Speler ziet:    heb je een addon met een infobalk, dan kan die het eerste punt van "Do this now" tonen (uit te zetten). Verbergt een andere addon het venster van de trainer, dan staat de knop voor oude rangen los op je scherm.
- Knoplabels:     SET_FOREVER_BARTEXT_TITLE
- Commando's:     /mh ranks button
- Spel:           WoW Forever

## 23 dec 2026 — nieuw instellingenvenster
- Tag + commit:   v6.1.0 / 690dc42
- Status:         staat op CurseForge (zie de regel 6.1.0 bovenaan)
- Mag op de site: ja zodra de status "staat op CurseForge" is (nog niet door Rob getest)
- Speler ziet:    alle instellingen in één eigen venster: groepen links, kaarten met schuifjes rechts, zoekvak, uitleg onderin en een pijltje terug naar aanbevolen. In WoW Forever stond dit tot nu toe alleen in het Settings-venster van het spel.
- Knoplabels:     SET_ALL_TITLE, SETWIN_BACK, SETWIN_SEARCH, SET_BTN_RECOMMENDED, SET_SEC_REC_BTN
- Commando's:     /mh settings
- Spel:           allebei

## 23 dec 2026 — "Doe dit nu" en het pijldoel op het tweede scherm van Twinmap
- Tag + commit:   v6.1.0 / 690dc42
- Status:         staat op CurseForge (zie de regel 6.1.0 bovenaan)
- Mag op de site: ja zodra de status "staat op CurseForge" is (nog niet getest door Rob)
- Speler ziet:    Heeft hij de addon Twinmap, dan kan hij daar op zijn tweede scherm de feed "Do this now" van MH kiezen, en
                  staat het doel van de MH-pijl op Twinmaps kaart. Zonder Twinmap verandert er niets.
- Knoplabels:     FDONOW_TITLE, FTWIN_MARKS_TITLE (kiezen gaat in Twinmap zelf)
- Commando's:     /mh twinmap (diagnose)
- Spel:           Forever

## 21 dec 2026 — 6.0.0 "Role Call" (rol-tips voor veel Forever-bazen)
- Tag + commit:   v6.0.0 / 09c876f
- Status:         staat op CurseForge (GEMETEN 21 dec 2026 14:49 UTC, CurseForge-API mods/1528577/files:
                  MidnightHelper-v6.0.0.zip 14:40:50 (12.0.7-12.1.7) en MidnightHelper-v6.0.0-forever.zip 14:42:49
                  (1.60.1), status 4 zoals 5.21.x; release-actie run 50824202721 groen; GitHub-release heeft beide zips)
- Mag op de site: ja zodra de status "staat op CurseForge" is (Robs go, letterlijk: "1 en 2 oke, 3 kan ik nog niet
                  doen … Daarna go")
- Speler ziet:    Zie `RELEASE_NOTES.md` (= `docs/CURSEFORGE_6.0.0.md`). Kort: Forever bazengids met tips per rol
                  (Tank/Healer/Damage) voor veel bazen in de 28 dungeons en 3 raids (24 dec verbeterd: hier stond "elke
                  baas", ook in de release-tekst van 6.0.0. GEMETEN: van 291 bazen 83 met drie rollen, 101 met twee, 72 met
                  één, 35 zonder); zelf je rol kiezen (zelfde keuze
                  als What to press); tab per wing, bazen als kaarten die vouwen; zoeken op een baas = klein kaartje met
                  rolknoppen; slaapzak-regel in Do this now; Winter Veil stap 1 voor de Horde (Durotar) + Powderfuse
                  Port; Barrow Deeps-ingang in Winterspring + Fallen Warden in het doodsvenster. Beide spellen: schakelaar
                  "Damage numbers over enemies". *(Getest door Rob 21 dec: rolknoppen, rol-tips, klein kaartje,
                  schadecijfers-schakelaar in Forever, Winter Veil Horde + Powderfuse. Nog niet: Barrow Deeps, slaapzak.)*
- Knoplabels:     rolknoppen = de client-woorden TANK / HEALER / DAMAGER (tooltips FDG_ROLE_BTN_PICK/_MINE/_AUTO/_SHARED);
                  SET_DMGNUM_TITLE
- Commando's:     /mh bosses, /mh winterveil
- Spel:           allebei (vooral Forever)
- Let op: Forever moet na de update herstarten (nieuw bestand). De twee regels van 20 dec hieronder (schadecijfers,
  slaapzak) gaan met deze release mee.

## 20 dec 2026 — Schakelaar: schadecijfers boven vijanden (beide spellen)
- Tag + commit:   geen tag / de commit van deze regel
- Status:         alleen op main
- Mag op de site: nee (niet getest, nog geen tag)
- Speler ziet:    Een schakelaar die de vliegende schade- en heal-cijfers boven vijanden aan of uit zet (de instelling
                  van het spel zelf). Hij toont de echte stand; in een gevecht wacht hij.
- Knoplabels:     SET_DMGNUM_TITLE
- Commando's:     /mh camera (diagnose)
- Spel:           allebei (Midnight: Settings; Forever: Quiet helpers)

## 20 dec 2026 — Forever: "je slaapzak is klaar" in Do this now
- Tag + commit:   geen tag / de commit van deze regel
- Status:         alleen op main
- Mag op de site: nee (niet getest, nog geen tag)
- Speler ziet:    In "Do this now" een regel als je Cozy Sleeping Bag klaar is en zijn buff Well-Rested weg is: rol
                  hem uit en lig er 3 minuten in voor +3% XP. Niet in een gevecht of dungeon, niet op level 60. Dit is de
                  buff van de slaapzak, niet de gewone rested XP van een herberg.
- Knoplabels:     geen (tekst FCAMP_BAG_READY_FMT)
- Commando's:     /mh camp (diagnose)
- Spel:           Forever

## 20 dec 2026 — 5.21.1: kerst (winterjasje en aftellen naar oud en nieuw)
- Tag + commit:   v5.21.1 / 4733211
- Status:         staat op CurseForge (GEMETEN 20 dec 2026 ~10:28 UTC, CurseForge-API mods/1528577/files:
                  MidnightHelper-v5.21.1.zip 10:01:38 en MidnightHelper-v5.21.1-forever.zip 10:03:39, status 4 zoals
                  5.21.0; release-actie run 50610508373 groen). Ook Rob, via Sparring, letterlijk: "Inmiddels staat ook al
                  dat de releases zijn approved".
- Mag op de site: ja zodra de status "staat op CurseForge" is (Robs go, letterlijk: "Nee, is goed zo. Doe maar een go.")
- Speler ziet:    Van 15 dec tot 2 jan: hulst in de hoeken van de MH-vensters, een dunne lijn langs de rand (Midnight
                  goud, Forever koper), een kerstmuts op het logo (minimapknop, titel van het Midnight-venster, QuickBar),
                  een randje sneeuw op de knoppen. Op 31 dec vanaf 22:00 (klok van je pc) een klokje tot middernacht, om
                  0:00 vuurwerk; niet in een gevecht, dungeon, delve of raid. Beide met een schakelaar.
                  *(Getest door Rob 20 dec in Forever, ronde 3; Midnight nog niet gezien.)*
                  Rechtzetting 5.21.0: de Winter Veil-stappen staan in "This week in Forever"; de "This week"-kaart op
                  Now heeft een knop naar de gids (niet "the Home page").
- Knoplabels:     WINTER_SW, NEWYEAR_SW
- Commando's:     /mh xmas, /mh xmas test
- Spel:           allebei

## 20 dec 2026 — 5.21.0 (Winter Veil, nieuwe bazengids-opmaak, hotfix-teksten)
- Tag + commit:   v5.21.0 / 71a3208 (de release-commit; versie 5.21.0 in beide toc's)
- Status:         staat op CurseForge (20 dec 2026: Robs screenshot, v5.21.0 en v5.21.0-forever op "Approved", via
                  Sparring 20-12; release-actie run 50597447666 groen, GitHub-release met beide zips GEMETEN)
- Mag op de site: ja (Robs go, letterlijk: "voor nu GO voor 5.21.0")
- Speler ziet:    Zie `RELEASE_NOTES.md` (= `docs/CURSEFORGE_5.21.0.md`). Kort: Forever Winter Veil-gids met pijl
                  (`/mh winterveil`, ook op Home, "This week" en de zoekbalk); bazengids rustiger (kop per wing,
                  waarschuwing in eigen kleur, buit onder de baas, gekozen dungeon gemarkeerd); meer dungeons
                  nagekeken; Camping, gratis Apprentice Riding (Paladin/Warlock), Riptide/Power Infusion/Soul Warding na
                  de hotfixes; Disenchant next bewaart set-items en niet verzamelde looks; rare-Target-knop zonder fout;
                  slaapzak-pijl via de passages. Beide spellen: zoekbalk met spelerswoorden. Midnight: Winter Veil-kaart
                  in het Codex (tot 9 jan), `/mh winterveil` opent hem. *(Getest door Rob 20 dec: Midnight Winter Veil +
                  zoekbalk, Forever Camping, bazengids-regels Whitemane/Ravager, en de nieuwe bazengids-opmaak: "Dit ziet er
                  veel beter uit, maar kan beter".)*
- Knoplabels:     FWV_OPEN_BTN, FOV_Q_DISENCHANTNEXT
- Commando's:     /mh winterveil, /mh bosses
- Spel:           allebei
- Let op: Forever moet na de update herstarten (nieuw bestand ForeverWinterVeil.lua). De regels van 17-19 dec hieronder
  gaan met deze release mee.

## 19 dec 2026 — Forever: teksten bijgewerkt na Blizzards hotfixes van 15, 17 en 18 dec
- Tag + commit:   geen tag / 4c55dca, c093fdb en de commit van deze regel
- Status:         alleen op main
- Mag op de site: nee (niet getest; pas bij de volgende release)
- Speler ziet:    Camping: een kampbuff gaat niet meer weg door een class-buff, hij geeft dan 0 en werkt daarna weer;
                  Camp Chair botst ook met Leader of the Pack. Riding: een paladin of warlock die na de class quest op
                  40 nog geen Apprentice Riding heeft, krijgt het gratis bij Lord Grayson Shadowbreaker / Danitha Morr
                  (paladin) of Zevrost / Ursula Deline (warlock); MH noemt daar geen "100 gold" meer. Andere classes
                  betalen nog gewoon bij de riding trainer. Class-tuning: Riptide (8 s cooldown, Chain Heal 50% meer,
                  heelt meteen), Power Infusion (de Priest krijgt hem altijd ook), Soul Warding (60% minder mana).
                  ⚠️ Staat op de site nog iets over "100 gold voor paladins" of "camp buff weg bij een classbuff", dan
                  is dat bij de volgende release verouderd.
- Knoplabels:     geen
- Commando's:     /mh play (How you play), Do this now, Wat is wat (FWIW_RIDING_B)
- Spel:           Forever

## 18 dec 2026 — Midnight: Winter Veil-kaart in de Codex
- Tag + commit:   geen tag / zie de commit van deze regel
- Status:         op main (18 dec 2026, Robs ja: "Ja doe maar"), ongetest in het spel
- Mag op de site: nee (niet getest; teksten uit Wowhead, MMO-Champion en wow.gg, niet in de client gemeten)
- Speler ziet:    In het Codex, onder "Weekly loop", een kaart over de Feast of Winter Veil 2026: wanneer, waar je begint,
                  de Greench-daily met de nieuwe mount, het Throw Bow-cadeau van 25 dec, en de housing-decor. De kaart
                  staat er alleen van 1 december tot 9 januari. `/mh winterveil` opent het Codex.
- Knoplabels:     geen
- Commando's:     /mh winterveil (op Midnight: opent het Codex; op Forever: het Winter Veil-venster)
- Spel:           Midnight
- Bijgewerkt 19 dec 2026: de kaart begint met "What is it." en staat nu in alle 8 talen (de/fr/es/pt/it/ru + esMX,
                  spelnamen gemeten in de retail-DB2 12.1.7.71586). Nog Engels in elke taal: Holly Twinklebright, Jolli
                  Maxiboom, Hobbs Copperpinch, Guardian of the Tree, Tree-fense (niet gemeten). Forever-venster: uitleg
                  bovenaan + beloningen per stap (19 dec). Nog steeds: alleen op main, niet getest.

## 18 dec 2026 — Forever: Winter Veil-gids met pijl
- Tag + commit:   geen tag / zie de commit van deze regel
- Status:         alleen op main
- Mag op de site: nee (niet getest)
- Speler ziet:    Zolang Feast of Winter Veil loopt: een regel op de startpagina en `/mh winterveil` (een venster) met de stappen
                  (Winter's Presents, Greatfather Winter, Treats, Reason for the Season, Greench, Metzen, Hero of the
                  Day, cadeaus 25 dec) en een pijl per stap. Plekken uit één bron of het midden van een stuk zijn
                  kandidaten; de pijl kan er naast uitkomen.
- Knoplabels:     FWV_BTN_ARROW, FWV_BTN_NOPIN
- Commando's:     /mh winterveil, /mh winterveil go <nummer>, /mh winterveil why
- Spel:           Forever

## 17 dec 2026 — Forever: disenchant bewaart set-items en niet verzamelde looks
- Tag + commit:   geen tag / zie de commit van deze regel
- Status:         alleen op main
- Mag op de site: nee (niet getest)
- Speler ziet:    De knop "Disenchant next" en Ctrl+Shift+klik slaan een item over dat in een equipment set zit of een
                  look heeft die je nog niet verzameld hebt. De tooltip van het item zegt waarom ("MH keeps it: …").
- Knoplabels:     FDE_KEEP_FMT, FDE_NEXT_KEPT_FMT
- Commando's:     /mh disenchant keep on|off
- Spel:           Forever

## 16 dec 2026 — RELEASE 5.20.0 (Forever: rondleiding, afstandsband, groepspaneel, tank-alarm, schild-balk, Legacy-klik, bazengids nagekeken)
- Tag + commit:   v5.20.0 / 06b2d3b (Rob via Sparring 16-12, letterlijk: "go voor 5.20.0")
- Status:         staat op CurseForge (GEMETEN 16 dec ~21:12 UTC: release-run 49904392108 success; CF-API toont
                  MidnightHelper-v5.20.0.zip (id 10364350, 12.0.7-12.1.7) en MidnightHelper-v5.20.0-forever.zip
                  (id 10364372, 1.60.1), beide status 4, release)
- Mag op de site: pas als de status "staat op CurseForge" is
- Speler ziet:    alles in `docs/CURSEFORGE_5.20.0.md` (= `RELEASE_NOTES.md`), met onderaan Robs persoonlijke regel over
                  een city trip naar Londen en daarna Winter Veil in Forever. Getest door Rob: rondleiding, afstandsband,
                  tank-alarm, Legacy-klik.
- Knoplabels:     FOV_TOUR_BTN, FRANGE_SW, FSHIELD_SW, FTANKALARM_SW, FPARTY_DUR_SW, FLEGACY_CLICK_FMT
- Commando's:     /mh tour
- Spel:           allebei (vooral Forever)

## 16 dec 2026 — Forever: rondleiding met Next
- Tag + commit:   geen tag / zie de commit van deze regel
- Status:         staat op CurseForge (in 5.20.0)
- Mag op de site: nee (in bouw, niet getest)
- Speler ziet:    "? Tour" bovenin het Forever-venster: een rondleiding van ~14 stappen met Back / Next / Skip, een gouden
                  kader om elk onderdeel en "Step N of M". De eerste keer dat je het venster opent, één keer de vraag
                  of je de rondleiding wilt (per account, nooit in een gevecht of dungeon).
- Knoplabels:     FOV_TOUR_BTN, FTOUR_OFFER_SW (Quiet helpers)
- Commando's:     /mh tour (check en reset zijn onze diagnose)
- Spel:           Forever (de motor ook in Midnight: "Step N of M" in de oude rondleiding)

## 16 dec 2026 — Forever: afstand tot je target + schild-balk
- Tag + commit:   geen tag / zie de commit van deze regel
- Status:         staat op CurseForge (in 5.20.0)
- Mag op de site: nee (in bouw, niet getest; beide standaard uit)
- Speler ziet:    Onder je target frame hoe ver je vijand is, gemeten met je eigen spells (Melee Range, "30 yd range",
                  "Target too close" voor een Hunter, "Out of range"). Onder je player frame een balk zolang je eigen
                  schild aan staat (Priest, Mage, Warlock): naam en seconden.
- Knoplabels:     FRANGE_SW, FSHIELD_SW (Quiet helpers)
- Commando's:     /mh distance [on|off], /mh shield [on|off] (test en de kale vorm zijn onze diagnose)
- Spel:           Forever

## 15 dec 2026 — Geen pop-ups in een gevecht
- Tag + commit:   geen tag / zie de commit van deze regel
- Status:         staat op CurseForge (in 5.20.0)
- Mag op de site: nee (nog niet uit; Rob via Sparring 15-12: "doe maar alleen 1", "B met rare toast als je die hebt aangezet")
- Speler ziet:    In een gevecht wachten MH's meldingen, de vervagende berichtjes en het Vault-venster tot het gevecht
                  voorbij is. Alleen gevechtshulp en de rare-melding tonen iets tijdens een gevecht.
- Knoplabels:     FIGHT_PROMISE, FIGHT_PROMISE_F (de zin onder de intro van All settings / Quiet helpers)
- Commando's:     geen voor spelers (/mh calm en /mh calm toast zijn onze diagnose; niet op de site)
- Spel:           allebei

## 14 dec 2026 — Forever: vinkje per verslagen baas + "volgende baas" in de bazengids
- Tag + commit:   geen tag / de commit die deze regel bevat
- Status:         staat op CurseForge (in 5.20.0)
- Mag op de site: nee (nog niet uit, niet getest)
- Speler ziet:    In de bazengids krijgt elke baas die in je huidige run stierf een groen vinkje; bovenaan staat
                  welke baas de volgende is. Geen kaart (Forever heeft geen dungeonkaart).
- Knoplabels:     FDG_NEXT_FMT, FDG_ALL_DOWN
- Commando's:     geen nieuwe (`/mh bosses runs` toont per baas of hij gezien is)
- Spel:           Forever

## 14 dec 2026 — Forever: route-lijn op de wereldkaart
- Tag + commit:   geen tag / de commit die deze regel bevat
- Status:         staat op CurseForge (in 5.20.0)
- Mag op de site: nee (nog niet uit, niet getest)
- Speler ziet:    Met een pijl naar iets ver weg: op de wereldkaart een stippellijn langs de route (wit lopen, blauw
                  boot/zeppelin, goud vlucht), dezelfde weg als het routepaneel naast de pijl.
- Knoplabels:     FROUTE_SW (bestaande schakelaar; uitleg in FROUTE_SW_DESC)
- Commando's:     geen nieuwe (`/mh travel` noemt de lijn)
- Spel:           Forever

## 14 dec 2026 — Forever Extras: library books voor elke class + 8 kleine gratis tassen
- Tag + commit:   geen tag / de commit die deze regel bevat
- Status:         staat op CurseForge (in 5.20.0)
- Mag op de site: nee (nog niet uit, niet getest)
- Speler ziet:    In het Forever-overzicht, tab Extras: een rij "Library books (every class)" met hoeveel boeken je
                  inleverde en de volgende beloning, en 8 kleine tassen uit gewone quests (8-12 vakjes) met "Help me with this".
- Knoplabels:     FCQ_LIB_TITLE, FCQ_EXTRA_HELP
- Commando's:     geen nieuwe
- Spel:           Forever

## 12 dec 2026 — RELEASE 5.19.0 (Forever: raids in de bazengids, threat meter, "Stuck on a quest?", "I have some time"; rust in dungeons; FAQ-tab)
- Tag + commit:   v5.19.0 / 823dd8c, run 49021923683 groen
- Status:         staat op CurseForge (GEMETEN, CF-API 12 dec): 10254992 MidnightHelper-v5.19.0.zip (12.0.7-12.1.7),
                  10255061 MidnightHelper-v5.19.0-forever.zip (1.60.1), beide status 4 (goedgekeurd), release
- Mag op de site: ja zodra "staat op CurseForge" (Rob via Sparring 12-12, letterlijk: "Ik heb een reload gedaan. Ik krijg
                  geen rode foutmelding, en Wit met helpen gaat normaal open, dus hier komt hij aan, letterlijk go.").
                  Nieuws: `docs/CURSEFORGE_5.19.0.md` (= `RELEASE_NOTES.md`). Cijferstrook: versie 5.19.0, datum 12 dec 2026.
                  **FAQ (Sparring):** bij deze release zet de site FAQ-vragen **7, 13 en 19 live** en trekt **7, 10, 11, 14,
                  16, 20 en 21** gelijk met de addon-antwoorden (Locales/enUS.lua FAQ_A*; _F = Forever-versie).
                  Herstart nodig (nieuwe bestanden). Pull-lampje: standaard UIT (zie de regel hieronder).
- Speler ziet:    alles in `docs/CURSEFORGE_5.19.0.md`; de regels hieronder met "staat op CurseForge (in 5.19.0)" zijn er een deel van.
- Knoplabels:     zie de regels hieronder
- Commando's:     /mh faq, /mh help, /mh time, /mh stuck, /mh threat, /mh pull, /mh calm
- Spel:           allebei

## 12 dec 2026 — Rust in dungeons (idee van Samtat)
- Tag + commit:   v5.19.0 / 70dbfa8
- Status:         staat op CurseForge (in 5.19.0)
- Mag op de site: ja zodra "staat op CurseForge"
- Speler ziet:    in een dungeon, raid, delve of battleground springen het upgrade-venster, het What's new-venster en de
                  "Open this"-knop niet meer open; ze komen één keer als je buiten bent. De chatregel komt meteen.
- Knoplabels:     geen nieuwe
- Commando's:     /mh calm
- Spel:           allebei

## 12 dec 2026 — Forever: wapenvaardigheden alleen wat bij je richting past
- Tag + commit:   v5.19.0 / a26564a, 2279fc1
- Status:         staat op CurseForge (in 5.19.0)
- Mag op de site: ja zodra "staat op CurseForge"
- Speler ziet:    "Do this now" noemt alleen de wapenvaardigheden die bij je richting passen; de rest staat in een kleine
                  grijze regel. Geen prijsgetal meer (niet gemeten).
- Knoplabels:     FDONOW_WEAP_FIT_ONE_FMT, FDONOW_WEAP_FIT_MANY_FMT, FDONOW_WEAP_OTHER_MANY_FMT
- Commando's:     /mh weapons
- Spel:           Forever

## 12 dec 2026 — Tab "Questions" (FAQ) in de addon
- Tag + commit:   v5.19.0 / 85a03d7
- Status:         staat op CurseForge (in 5.19.0)
- Mag op de site: ja zodra "staat op CurseForge". Site-vraag 7 bijwerken (`/mh help` bestaat nu), 13 en 19 erbij.
- Speler ziet:    een tab "Questions" (nl "Vragen") met 26 vragen (per spel 23): klik = antwoord klapt open; bovenaan de
                  Discord-link om te kopiëren. Midnight: zijbalk Tools. Forever: tab rechts, na Characters.
                  De addon-antwoorden zijn de bron; deze wijken af van het concept en horen op de site gelijk te worden:
                  7, 10, 11, 14, 16, 19, 20, 21 (zie Locales/enUS.lua FAQ_A*; _F = de Forever-versie).
- Knoplabels:     TAB_FAQ, FAQ_Q1..FAQ_Q26, FAQ_A1..FAQ_A26
- Commando's:     /mh faq
- Spel:           allebei

## 12 dec 2026 — Checkup blok K: resetknop, Vault-herinnering, aanbevolen-stand
- Tag + commit:   v5.19.0 / 64be398
- Status:         staat op CurseForge (in 5.19.0)
- Mag op de site: ja zodra "staat op CurseForge". FAQ-vragen 13 en 19 mogen erbij.
- Speler ziet:    onderaan de instellingen (Midnight: Instellingen-tab; Forever: tandwiel → Quiet helpers) een knop
                  "Reset Midnight Helper" met twee keuzes: alleen instellingen, of ook je gegevens (opnieuw beginnen).
                  Taal, toegankelijkheid en de weg terug voor balken/toetsen blijven altijd. Nieuwe spelers: de Vault-
                  herinnering is standaard alleen popup + minimap (chat en pulseren zelf aan te zetten). "Alles op
                  aanbevolen" laat toegankelijkheid (gesproken castnaam, grote gevaar-melding) staan.
- Knoplabels:     SET_RESET_BTN, SET_RESET_SETTINGS, SET_RESET_ALL, SET_RESET_HEAD
- Commando's:     geen nieuwe
- Spel:           allebei

## 11 dec 2026 — Forever: "Ik heb 30 minuten"
- Tag + commit:   v5.19.0 / f71f82d
- Status:         staat op CurseForge (in 5.19.0)
- Mag op de site: ja zodra "staat op CurseForge"
- Speler ziet:    kies 20/30/45/60 minuten; MH kiest quests uit je log die passen, in een handige volgorde, met een
                  Weg-knop per stap, en eindigt bij de dichtstbijzijnde inn (rested XP).
- Knoplabels:     FTIME_TOOL_NAME, FTIME_MIN_FMT, FTIME_TITLE_FMT
- Commando's:     /mh time, /mh time 45, /mh time check
- Spel:           Forever

## 11 dec 2026 — Forever: pull-stoplicht bij je target
- Tag + commit:   v5.19.0 / f23bd7d, b4bd4ca, 2277b11
- Status:         staat op CurseForge (in 5.19.0)
- Mag op de site: ja zodra "staat op CurseForge". 🔴 Standaard UIT (Rob 12 dec: "standaard uitzetten"); MH vraagt het
                  één keer in New choices; aanzetten in Quiet helpers.
- Speler ziet:    (als hij hem aanzet) buiten een gevecht, bij een monster als target, een klein lampje boven je target:
                  groen Easy, oranje Careful, rood Risky; muis erop = waarom (level, elite/rare, vijanden dichtbij, health/mana).
- Knoplabels:     FPULL_SW, FPULL_GREEN, FPULL_ORANGE, FPULL_RED
- Commando's:     /mh pull, /mh pull test, /mh pull on|off
- Spel:           Forever

## 10 dec 2026 — RELEASE 5.18.5 (Forever: upgrade-venster, pet in Do this now, beste potion op de toets)
- Tag + commit:   v5.18.5 / d78bb47, run 48647368649 groen
- Status:         staat op CurseForge (GEMETEN, CF-API 10 dec): 10202562 MidnightHelper-v5.18.5.zip (12.0.7-12.1.7),
                  10202582 MidnightHelper-v5.18.5-forever.zip (1.60.1), beide status 4 (goedgekeurd), release
- Mag op de site: ja zodra "staat op CurseForge" (Rob via Sparring 10-12, letterlijk: "ok release"). Nieuws:
                  `docs/CURSEFORGE_5.18.5.md` (= `RELEASE_NOTES.md`). Cijferstrook: versie 5.18.5, datum 10 dec 2026.
                  Herstart nodig in Forever (nieuwe bestanden ForeverPet.lua, ForeverPetData.lua, het wear-icoon).
- Speler ziet:    alles in `docs/CURSEFORGE_5.18.5.md`; de regels hieronder zijn er een deel van. Upgrade-venster en
                  pet-regel *(getest door Rob)*.
- Knoplabels:     zie de regels hieronder
- Commando's:     /mh pickup [window|notice|off], /mh pet
- Spel:           Forever (Midnight: alleen de versie)

## 10 dec 2026 — Forever: upgrade-venster als er betere gear in je tas valt
- Tag + commit:   v5.18.5 / 939c933 (+ 4be0833 onderkant)
- Status:         staat op CurseForge
- Mag op de site: ja (Rob: "ok release")
- Speler ziet:    valt er gear in je tas die beter is dan wat je draagt, dan komt een venster met het item, de winst groot
                  en groen, een groot icoon om het aan te trekken en "Not this one". Kiezen in de instellingen: Window /
                  Notice / Off. Alleen in Forever; Midnight houdt de korte melding.
- Knoplabels:     PICKUP_WIN_HEAD, FWEAR_BTN, FWEAR_SKIP, SET_PICKUP_MODE_WINDOW, SET_PICKUP_MODE_NOTICE, SET_PICKUP_MODE_OFF
- Commando's:     /mh pickup [window|notice|off]
- Spel:           Forever

## 10 dec 2026 — Forever Hunter: je pet in "Do this now"
- Tag + commit:   v5.18.5 / 79f7e81 (+ 4f877b3)
- Status:         staat op CurseForge
- Mag op de site: ja (Rob: "ok release")
- Speler ziet:    met vrije training points zegt "Do this now" wat je pet NU kan leren met Beast Training, of anders de
                  volgende stap (op welk pet-level de pet trainer iets nieuws heeft, of welk dier je tamt). Geen knop
                  "Train all" meer onder het Beast Training-venster.
- Knoplabels:     FDONOW_PET_HEAD_FMT, FDONOW_PET_TEACH_FMT, FDONOW_PET_TRAINER_NOW_FMT, FDONOW_PET_AT_LEVEL_FMT,
                  FDONOW_PET_TAME_FMT
- Commando's:     /mh pet
- Spel:           Forever

## 8 dec 2026 — RELEASE 5.18.4 (toetsenblok na Blizzards terugzet; fouten in /mh report; Forever "Quest N of M")
- Tag + commit:   v5.18.4 / 80a4d90, run 48149000328 groen (ook het nieuwe slot vóór de upload)
- Status:         staat op CurseForge (GEMETEN, CF-API 8 dec): 10144743 MidnightHelper-v5.18.4.zip (12.0.7-12.1.7),
                  10144780 MidnightHelper-v5.18.4-forever.zip (1.60.1), beide status 4 (goedgekeurd), release
- Mag op de site: ja zodra "staat op CurseForge" (Rob via Sparring 08-12, letterlijk: "Go voor 5.18.4."). Nieuws:
                  `docs/CURSEFORGE_5.18.4.md` (= `RELEASE_NOTES.md`). Cijferstrook: versie 5.18.4, datum 8 dec 2026.
                  Herstart nodig in Midnight én Forever (nieuw bestand ErrorLog.lua).
- Speler ziet:    na Blizzards terugzet van toetsen (9 dec, EU 10 dec) vraagt MH bij het inloggen of hij de bloktoetsen
                  terug mag zetten: klik "Put keys back" *(getest door Rob)*. Ongedaan maken verandert alleen nog toetsen
                  die MH zelf zette. /mh report neemt nu de laatste MH-fouten en je andere addons mee *(getest door Rob)*.
                  Forever: "Quest 3 of 9" op het class-quest-kaartje *(getest door Rob)*.
- Knoplabels:     KEYBLOCK_KEYS_YES, KEYBLOCK_KEYS_NO, KEYBLOCK_KEYS_ASK_FMT
- Commando's:     /mh report (bestond al; nu met fouten en addons)
- Spel:           allebei (toetsenblok, report: allebei; "Quest N of M": Forever)

## 7 dec 2026 — Forever: het class-quest-kaartje zegt "Quest N of M"
- Tag + commit:   v5.18.4 (commit fe0df61)
- Status:         staat op CurseForge (in 5.18.4)
- Mag op de site: ja, met de release (getest door Rob 8 dec: "1 en 2 gecontroleerd en goed gekeurd")
- Speler ziet:    bovenaan elk class-quest-kaartje klein "Quest 3 of 9 · Shaman · Level 20": hoeveel quests de keten
                  heeft en waar je zit. Geen tijd. Niet bij ketens met twee takken tegelijk.
- Knoplabels:     FCQ_CARD_STEP_FMT (bestond al)
- Commando's:     geen
- Spel:           Forever

## 7 dec 2026 — RELEASE 5.18.3 (Forever: nieuwe Extras-tab; rust bij level-up; gear-tip enchant; Shaman shocks; fixes)
- Tag + commit:   v5.18.3 / 6a57cba, run 47905832212 groen
- Status:         staat op CurseForge (GEMETEN, CF-API 7 dec): 10120359 MidnightHelper-v5.18.3.zip (12.0.7-12.1.7),
                  10120399 MidnightHelper-v5.18.3-forever.zip (1.60.1), beide status 4 (goedgekeurd), release
- Mag op de site: ja zodra "staat op CurseForge" (Rob via Sparring 07-12: "Go voor 5.18.3. Vermeld ook duidelijk bij de
                  changelog dat we nu een tabblad Extra's hebben voor de extra dingen die we zoveel mogelijk gaan vullen
                  in de komende tijd."). Nieuws: `docs/CURSEFORGE_5.18.3.md` (= `RELEASE_NOTES.md`). Cijferstrook:
                  versie 5.18.3, datum 7 dec 2026. Herstart nodig in Midnight én Forever (nieuw bestand Calm.lua).
- Speler ziet:    zie de release-tekst; bovenaan de Extras-tab die we de komende tijd verder vullen. Extras-tab en
                  kaartje *(getest door Rob: "dat is goedgekeurd")*; gear-tip enchant *(getest door Rob)*.
- Knoplabels:     FOV_TAB_EXTRAS, FCQ_EXTRA_HELP, FCQ_EXTRA_GO, FGEAR_ENCH_COST_FMT
- Commando's:     geen nieuwe voor spelers
- Spel:           allebei (Extras, gear-tip, Shaman, fixes: Forever; rust bij level-up: allebei)

## 7 dec 2026 — Forever Extras: drie grotere tassen en de gratis eerste mount
- Tag + commit:   v5.18.3
- Status:         staat op CurseForge (in 5.18.3)
- Mag op de site: ja, met de release (getest door Rob)
- Speler ziet:    op de Extras-pagina staan nu ook Explorer's Knapsack (14 vakjes, vanaf 35), Red Bag (16, vanaf 55),
                  Hyjal Postal Satchel (18 + trinket, vanaf 56) en "Your first mount (free)" (vanaf 40, per ras,
                  alle 9 rassen; Tauren sinds de tweede commit van 7 dec). "Help me with this" geeft kaartje + pijl per stap. De zoekbalk vindt ze.
- Knoplabels:     FCQ_EXTRA_HELP, FCQ_EXTRA_GO (bestonden al); FCQ_MOUNT_NAME
- Commando's:     /mh classquest (diagnose)
- Spel:           Forever

## 6 dec 2026 — Geen pop-ups bij een level-up in een gevecht of dungeon (idee van Samtat)
- Tag + commit:   v5.18.3
- Status:         staat op CurseForge (in 5.18.3)
- Mag op de site: ja, met de release
- Speler ziet:    levelt hij in een gevecht of dungeon, dan komen vuurwerk en vensters van MH pas als hij eruit is,
                  één keer. Chatregels blijven.
- Knoplabels:     geen nieuwe
- Commando's:     /mh calm (diagnose, meetknop)
- Spel:           allebei

## 6 dec 2026 — Forever: questketen Cozy Sleeping Bag, voor elke class (idee van Samtat)
- Tag + commit:   v5.18.3
- Status:         staat op CurseForge (in 5.18.3)
- Mag op de site: ja, met de release
- Speler ziet:    (bijgewerkt 7 dec: Extras is nu een eigen tab, niet meer onder Your class) nieuw tabje "Extras" (Overzicht → Your class) met uitleg over de Cozy Sleeping Bag (6 quests, dingen op
                  de grond) en een knop "Help me with this"; pas dan een kaartje per stap met de pijl, en vuurwerk als je
                  hem hebt. NIET in "Do this now" (Rob: "optie A").
- Knoplabels:     FOV_TAB_EXTRAS, FCQ_EXTRA_HELP, FCQ_EXTRA_GO, FCQ_CARD_GEN_FMT
- Commando's:     /mh classquest (diagnose), /mh fireworks
- Spel:           Forever

## 6 dec 2026 — RELEASE 5.18.2 (Midnight: vliegklok; Forever: post-envelop + dorpsbussen, class-quest-fix; geen meldingen als je dood bent)
- Tag + commit:   v5.18.2 / 355bb46, run 47683319376 groen
- Status:         staat op CurseForge (GEMETEN, CF-API 6 dec): 10092509 MidnightHelper-v5.18.2.zip (12.0.7-12.1.7),
                  10092534 MidnightHelper-v5.18.2-forever.zip (1.60.1), beide status 4 (goedgekeurd), release
- Mag op de site: ja zodra "staat op CurseForge" (Rob via Sparring 06-12: "Je hebt een go voor 5.18.2"). Nieuws:
                  `docs/CURSEFORGE_5.18.2.md` (= `RELEASE_NOTES.md`). Cijferstrook: versie 5.18.2, datum 6 dec 2026.
                  Herstart nodig in Midnight én Forever.
- Speler ziet:    zie de release-tekst. Rob: "Testronje voor Midnight Forever is goed gegaan" *(getest door Rob; welke
                  punten precies staat in TESTLIJST)*; post-envelop + pijl *(getest door Rob)*.
- Knoplabels:     FFLY_SW (Midnight: instellingen → Route arrow)
- Commando's:     geen nieuwe voor spelers
- Spel:           allebei

## 6 dec 2026 — Vliegklok ook in Midnight (punt V)
- Tag + commit:   v5.18.2
- Status:         staat op CurseForge (in 5.18.2)
- Mag op de site: ja
- Speler ziet:    Tijdens een vlucht telt een klein paneel af tot de landing. De eerste keer op een route telt het op;
                  daarna weet MH de tijd en staat die ook in de tooltip van het vliegpunt op de vliegkaart.
- Knoplabels:     FFLY_SW, FFLY_SW_DESC_MN (instellingen, kopje Route-pijl)
- Commando's:     /mh flighttimer, /mh flighttimer test
- Spel:           Midnight (Forever had het al sinds 5.18.1)

## 6 dec 2026 — RELEASE 5.18.1 (Forever: vluchten, gebied-tip, gear-tip, spell-tooltips, rare-knop, Hearthstone; fout in een gevecht weg)
- Tag + commit:   v5.18.1 / 8dec061, run 47643332993 groen
- Status:         staat op CurseForge (GEMETEN, CF-API 6 dec): 10082742 MidnightHelper-v5.18.1.zip (12.0.7-12.1.7),
                  10082771 MidnightHelper-v5.18.1-forever.zip (1.60.1), beide status 4 (goedgekeurd), release
- Mag op de site: ja zodra "staat op CurseForge" (Rob via Sparring 06-12: "go voor 5.18.1"). Nieuws:
                  `docs/CURSEFORGE_5.18.1.md` (= `RELEASE_NOTES.md`). Cijferstrook: versie 5.18.1, datum 6 dec 2026.
                  Forever: herstart nodig; Midnight: /reload.
- Speler ziet:    zie de regels hieronder en de release-tekst; "Do this now"-gebied-tip met `/mh zonetip test`
                  *(getest door Rob)*, spell-tooltips in How you play *(getest door Rob)*, de rest nog niet in het spel.
- Knoplabels:     FFLY_SW, FZONE_BTN
- Commando's:     geen nieuwe voor spelers
- Spel:           Forever (+ de tooltip-fix voor allebei)

## 6 dec 2026 — Forever: aftelklok tijdens een vlucht + vliegtijd op de vliegkaart
- Tag + commit:   v5.18.1 (in de release hierboven)
- Status:         staat op CurseForge
- Mag op de site: ja zodra 5.18.1 "staat op CurseForge"
- Speler ziet:    tijdens een vlucht een klein paneel dat aftelt tot de landing, met een balkje; op de vliegkaart de
                  vliegtijd in de tooltip van een vliegpunt. Eerst een schatting (~), na één keer vliegen de echte tijd.
- Knoplabels:     FFLY_SW (Quiet helpers)
- Commando's:     /mh flighttimer (diagnose; test)
- Spel:           Forever

## 5 dec 2026 — RELEASE 5.18.0 (Forever: leeg vakje in een vorm, Doe dit nu blijft staan in een gevecht, hotfix-teksten; lichter laden)
- Tag + commit:   v5.18.0 / 8c79697, run 47517687817 groen
- Status:         staat op CurseForge (GEMETEN, CF-API 5 dec): 10057927 MidnightHelper-v5.18.0.zip (12.0.7-12.1.7),
                  10057968 MidnightHelper-v5.18.0-forever.zip (1.60.1), beide status 4 (goedgekeurd), release
- Mag op de site: ja zodra "staat op CurseForge" (Rob via Sparring 05-12: "Go"). Nieuws: `docs/CURSEFORGE_5.18.0.md`
                  (= `RELEASE_NOTES.md`). Cijferstrook: versie 5.18.0, datum 5 dec 2026. Toc gewijzigd: HERSTART nodig.
- Speler ziet:    Forever: een toets die in je vorm niets doet (Bear, Cat, Stealth, een stance) toont een leeg vakje
                  *(getest door Rob)*; "Doe dit nu" blijft staan in een gevecht *(getest door Rob)*; Lone Wolf 15%,
                  Strider Kick deelt cooldown met Aimed Shot/Multi-Shot, Elder Bloodmane-regel weg. Iedereen: Escape in
                  een gevecht zonder fout bij reisvensters; lichter laden; chatregel als toetsen niet bewaard zijn.
- Knoplabels:     FDONOW_KEEP_COMBAT, SET_FOREVER_DONOW_COMBAT_TITLE
- Commando's:     geen nieuwe
- Spel:           allebei (meeste punten Forever)

## 4 dec 2026 — RELEASE 5.17.1 (Forever: rol-knoppen op What to press, betere Order now, wapens, Druid C in een gevecht)
- Tag + commit:   v5.17.1 / b67ecad, run 47408634047 groen
- Status:         staat op CurseForge (GEMETEN, CF-API 4 dec): 10042441 MidnightHelper-v5.17.1.zip (12.0.7-12.1.7),
                  10042489 MidnightHelper-v5.17.1-forever.zip (1.60.1), beide status 4 (goedgekeurd), release
- Mag op de site: ja zodra "staat op CurseForge" (Rob via Sparring 04-12: "Ja, go voor 5.17.1"). Nieuws:
                  `docs/CURSEFORGE_5.17.1.md` (= `RELEASE_NOTES.md`). Cijferstrook: versie 5.17.1, datum 4 dec 2026.
                  Geen nieuwe bestanden: /reload.
- Speler ziet:    Forever: bovenaan het paneel What to press rol-iconen voor Druid, Priest, Paladin en Shaman (klik =
                  die rol, nog eens = automatisch); Order now zet Backstab vlak vóór Sinister Strike en zet
                  situatie-spells als regel onder de rij; geen "Upgrade" meer voor een wapen dat spells uitzet;
                  Druid C in Bear/Cat in een gevecht: Rejuvenation, volgende C terug in die vorm. *(getest door Rob:
                  rol-knopjes als Druid, Backstab-plek, Druid C v2 en v3, C-plaatje)*
- Knoplabels:     FORDER_ROLEBTN_SW, FORDER_ROLE_TIP_PICK, FOV_TAB_KEYS
- Commando's:     /mh order roles on|off
- Spel:           Forever

## 3 dec 2026 — RELEASE 5.17.0 (Midnight: nieuwe eerste pagina "Overview" + Talebound-uitleg + december-events; Forever: wapensoort, When needed, kosten in Skill up)
- Tag + commit:   v5.17.0 / bc62c6e (run 47151931217 groen, 16:33-16:37Z; GitHub-release met beide zips GEMETEN)
- Status:         staat op CurseForge (GEMETEN, CF-API 3 dec avond): 10014075 MidnightHelper-v5.17.0.zip (12.0.7-12.1.7)
                  en 10014116 MidnightHelper-v5.17.0-forever.zip (1.60.1), releaseType 1, goedgekeurd ~20:32Z.
- Mag op de site: ja zodra "staat op CurseForge" (Rob via Sparring 03-12: "go"; getest door Rob: "Volgens mij ziet het er
                  allemaal goed uit")
- Speler ziet:    MH opent op een nieuwe pagina met vijf kaarten (Wat doe ik nu, Great Vault, Delves, Deze week in het
                  spel, Gear), elk met één knop naar het tabblad; vinkje om op Deze week te openen zoals vroeger. In "In
                  the game now": december-events (een week vooraf) en een korte Talebound-uitleg met waarschuwing om een
                  reservekopie van de WTF-map te maken. Forever: Skill up toont wat de ontbrekende ingrediënten kosten.
- Knoplabels:     TAB_OVERVIEW, OVERVIEW_OPEN_THISWEEK, OVERVIEW_BTN_WEEK, TAB_DELVES (Vault-knop), OVERVIEW_BTN_DELVES,
                  OVERVIEW_BTN_EVENTS, OVERVIEW_BTN_GEAR, NEWS_TALEBOUND
- Commando's:     /mh, /mh news
- Spel:           Midnight (Overview, nieuws) / Forever (kosten)

## 2 dec 2026 — RELEASE 5.16.0 (Forever: elke spell uitgelegd, What to press: noodknoppen, CC, Keep on alleen wat je mist, inklappen) — STAAT OP CURSEFORGE
- Tag + commit:   v5.16.0 / e963a88 (run 46970888916 groen)
- Status:         staat op CurseForge (bestanden 9977615 Midnight 12.0.7-12.1.7, 9977688 Forever 1.60.1; Release; GEMETEN
                  via de CF-API 2 dec)
- Mag op de site: ja zodra het op CurseForge staat (Rob via Sparring 02-12: *"doe de controle ronde en go voor een
                  release, zeg jij maar welk nr die moet krijgen"*; tekst *"oke"*). Nieuws: `docs/CURSEFORGE_5.16.0.md`
                  (= `RELEASE_NOTES.md`). Cijferstrook: versie 5.16.0, datum 2 dec 2026. Geen nieuwe bestanden: /reload.
- Speler ziet:    Forever, het paneel What to press: onder When needed nu ook noodknoppen, dispels en crowd control per
                  class (Shield Wall, Divine Shield, Polymorph, Blind, Freezing Trap …); Keep on toont alleen de buffs die
                  je NU mist (alles aan = "Everything is on."), plus Moonkin Form, Divine Spirit en Instant Poison; de kopjes
                  Keep on en When needed klap je in met een klik (per character onthouden, ingeklapt met een teller, ook
                  op slot); Keep on volgt je buffs ook in een gevecht (getest door Rob: Battle Shout). Plus elke spell die
                  een class kan leren heeft uitleg; tas-vol en writs volgen je tassen; alt-recepten per server.
- Knoplabels:     FORDER_H_KEEP, FORDER_H_SITU, FORDER_KEEP_ALLON
- Commando's:     /mh order why (zegt nu ook welke buffs aan staan of missen en wat ingeklapt is)
- Spel:           Forever

## 2 dec 2026 — RELEASE 5.15.0 (patch 12.1.7: Coreway + Folio; Forever: verzamelplekken, beginners, ras-spells) — STAAT OP CURSEFORGE
- Tag + commit:   v5.15.0 / 6c3af12 (run 46891750340 groen)
- Status:         staat op CurseForge (bestanden 9968193 Midnight, 9968207 Forever; Release; GEMETEN via de CF-API 2 dec)
- Mag op de site: ja zodra het op CurseForge staat (Rob via Sparring 02-12: *"Dan gaan we nu voor een go voor een
                  release."*). Nieuws voor de homepage: `docs/CURSEFORGE_5.15.0.md` (= `RELEASE_NOTES.md`). Cijferstrook:
                  versie 5.15.0, datum 2 dec 2026. NIEUWE bestanden: spelers moeten het spel herstarten.
- Speler ziet:    Midnight 12.1.7: The Coreway Advance open boven "Also handy" met startplek (Lor'themar of Shift-J),
                  Show the way, teller n/14 en een eenmalig kaartje per character; Folio 7 stappen + 2 runen, route stap 6
                  met waypoint naar de Missive; Spaans "Ciudad de Lunargenta". Forever: verzamelplekken op kaart en
                  minimap; What is what voor beginners + alleen jouw class; "5 things to know"; pet-taunt-melding;
                  ras-spells in What to press; oude MH-macro's opruimen; alle klassen opnieuw nagelopen; Find: pet-,
                  demon-, portal-trainers. *(getest door Rob: Coreway-blok, teller, kaartje, Show the way, Folio-route,
                  Troll-rasregels, macro's opruimen)*
- Knoplabels:     HOME_SECTION_CORE, HOME_CORE_ROUTE_BTN, HOME_CAMPAIGN_PROGRESS_FMT, OMNIUM_START_NAME, FWIW_ALLCLASSES,
                  NEWC_MCLEAN_HEAD, FGATHER_SW
- Commando's:     /mh gather, /mh macros clean, /mh new
- Spel:           allebei

## 2 dec 2026 — Toetsenblok Forever: minder macro's
- Tag + commit:   geen tag
- Status:         staat op CurseForge (in 5.15.0)
- Mag op de site: nee (wacht op de release)
- Speler ziet:    een toets die niets hoeft te kiezen krijgt de spell zelf (echt icoon, geen "MH …"-naam); MH gebruikt de echte macro-ruimte van 30 per character, dus geen macro's met een code meer in de accountlijst.
- Knoplabels:     geen nieuwe
- Commando's:     geen nieuwe
- Spel:           Forever

## 2 dec 2026 — What is what: alleen jouw class
- Tag + commit:   geen tag
- Status:         staat op CurseForge (in 5.15.0)
- Mag op de site: nee (wacht op de release)
- Speler ziet:    What is what toont geen onderwerpen meer van een andere class (hunter-pets, rogue-poisons, mage-Comprehension); een knop zet ze terug.
- Knoplabels:     FWIW_ALLCLASSES
- Commando's:     geen
- Spel:           Forever

## 1 dec 2026 (avond) — Forever: Find → Pet Trainer, Stable Master, Demon Trainer, Portal Trainer; class quests Troll warlock + Skyborne druid
- Tag + commit:   geen tag (zie git log 1 dec: "pet/demon/portal trainers and stable masters")
- Status:         staat op CurseForge (in 5.15.0)
- Mag op de site: nee (nog niet uit, niet getest)
- Speler ziet:    Forever: Find heeft voor Hunters "Pet Trainer" en "Stable Master", voor Warlocks "Demon Trainer", voor
                  Mages "Portal Trainer" (de dichtstbijzijnde eerst, met de pijl); ook in het stads-overzicht. Troll
                  warlocks krijgen de class quests op 20/30/40; Skyborne druids een Teleport: Moonglade-keten op 10.
- Knoplabels:     FCITY_CAT_PETTRAINER, FCITY_CAT_STABLE, FCITY_CAT_DEMONTRAINER, FCITY_CAT_PORTALTRAINER
- Commando's:     /mh vendor pet, /mh vendor stablemaster, /mh vendor demon, /mh vendor portal, /mh classquest
- Spel:           Forever

## 1 dec 2026 — Forever: rijden op 40 (Find → Riding Trainers) + Undead paladin Charger-keten
- Tag + commit:   geen tag (zie git log 1 dec: "Undead paladin Forsaken Charger" en "riding at 40")
- Status:         staat op CurseForge (in 5.15.0)
- Mag op de site: nee (nog niet uit, niet getest)
- Speler ziet:    Forever: vanaf 30 een tip om goud te sparen voor rijden; op 40 in Do this now "Learn to ride" met de
                  zone van de rij-trainer van je ras en een knop met de pijl; Find heeft een nieuwe lijst "Riding
                  Trainers" (jouw ras gemarkeerd). Undead paladin: de class-quest-keten voor de Forsaken Charger op 60.
- Knoplabels:     FCITY_CAT_RIDING, FCITY_RIDING_YOURS, FCQ_BTN
- Commando's:     /mh vendor ride, /mh classquest
- Spel:           Forever

## 1 dec 2026 — Forever: verzamelplekken, Skill up voor verzamelberoepen, "Your quests here", changelog alleen nieuw
- Tag + commit:   geen tag (zie git log 1 dec)
- Status:         staat op CurseForge (in 5.15.0)
- Mag op de site: nee (nog niet uit; deels getest door Rob)
- Speler ziet:    Forever: eigen verzamelplekken als stipjes op de wereldkaart (schakelaar, standaard uit); Skill up ook
                  voor Mining, Herbalism, Skinning en Fishing *(getest door Rob: Herbalism)*; in de bazengids "Your quests
                  here"; changelog toont alleen wat nieuw is *(getest door Rob)*; "Keep on" toont je eigen toets
                  *(getest door Rob)*.
- Knoplabels:     FGATHER_SW, FSRC_GO_FMT, FDG_MYQ_HEAD, CHANGELOG_OLDER
- Commando's:     /mh gather, /mh skillup, /mh bosses, /mh changelog
- Spel:           Forever (changelog: allebei)

## 1 dec 2026 — Patch 12.1.7: Omnium Folio 7 stappen + campagne "The Coreway Advance" op Home
- Tag + commit:   geen tag (commit: zie git log, 1 dec "Patch 12.1.7 day")
- Status:         staat op CurseForge (in 5.15.0)
- Mag op de site: nee (nog niet uit, niet getest)
- Speler ziet:    alleen op een 12.1.7-client: de Folio-tab legt 7 stappen uit en toont de 2 nieuwe runen (Rune of
                  Empowerment, Rune of Critical Mass) als "Step 6 or 7"; Codex-artikel Folio: stap 6 heet Archival Logic,
                  stap 7 heeft twee routes; Home toont de nieuwe campagne (14 quests) tot je hem af hebt.
- Knoplabels:     OMNIUM_STEP_6OR7, HOME_SECTION_CORE, HOME_CORE_ROUTE_BTN
- Commando's:     /mh campaign (toont ook de nieuwe keten)
- Spel:           Midnight

## 30 nov 2026 — RELEASE 5.14.0 (What to press per klasse nagelopen, Moonglade, Train all, Cat → Shred) — STAAT OP CURSEFORGE
- Tag + commit:   v5.14.0 / bfc36c0 (run 46519829073 groen)
- Status:         staat op CurseForge (bestanden 9938917 Midnight, 9938943 Forever; Release; GEMETEN via de CF-API)
- Mag op de site: ja zodra het op CurseForge staat (Rob via Sparring 30-11: *"Go"*). Nieuws voor de homepage:
                  `docs/CURSEFORGE_5.14.0.md` (= `RELEASE_NOTES.md`). Cijferstrook: versie 5.14.0, datum 30 nov 2026.
- Speler ziet:    What to press voor alle 9 klassen nagelopen (situatie-regels i.p.v. stappen, AoE-rij, Keep on,
                  class-quest-regels met Show the way, interrupts); chatmelding "nieuwe trainer-spells" (Cat Form → Shred);
                  Train all vraagt een tweede klik; geen teleport-advies naar de plek waar je al bent (Moonglade);
                  Druid C in een gevecht terug naar je vorm. *(getest door Rob: Druid C als Bear)*
- Knoplabels:     FORDER_H_KEEP, FORDER_H_SITU, FTRAIN_ALL_CONFIRM_FMT
- Commando's:     geen nieuwe voor spelers
- Spel:           Forever

## 29 nov 2026 — RELEASE 5.13.0 (alle regels van 28 en 29 nov hieronder, plus de drie hieronder) — STAAT OP CURSEFORGE
- Tag + commit:   v5.13.0 / aa08df3 (run 46258515258 groen)
- Status:         staat op CurseForge (bestanden 9887667 Midnight, 9887706 Forever; Release; GEMETEN via de CF-API)
- Mag op de site: ja zodra het op CurseForge staat (Rob via Sparring: *"Go voor een release."*). Nieuws voor de
                  homepage: `docs/CURSEFORGE_5.13.0.md` (= `RELEASE_NOTES.md`). Cijferstrook: versie 5.13.0, datum 29 nov 2026.
- Speler ziet:    alles van 28 en 29 nov hieronder (writs, What is what, What to press met icoontjes en vormen, Back, [?]),
                  plus: Druid C = heal-knop (uit Bear/Cat + Rejuvenation; nog eens C = Healing Touch), Ferocious Bite op X,
                  Enrage als eerste stap van de Bear; handige macro "Out of mana: tell the group"; nieuwe rare-lijst;
                  Taunt-regel Prot Warrior. *(getest door Rob: What to press met icoontjes, Druid Bear-schermpje, What is what)*
- Knoplabels:     FMAC_DRINKCALL_TITLE (nieuw), verder zie de regels hieronder
- Commando's:     geen nieuwe voor spelers
- Spel:           Forever

## 29 nov 2026 — Forever: What to press voor beren, katten en stances; knop om hem aan te zetten
- Tag + commit:   geen tag (commit: zie git log, "What to press for form roles")
- Status:         staat op CurseForge (v5.13.0)
- Mag op de site: nee (nog niet getest, niet uit)
- Speler ziet:    Een Druid-tank ziet nu "Bear Form aan" en Maul als gewone aanval (Swipe pas bij drie of meer vijanden);
                  een Cat-Druid zijn Cat-volgorde; Warriors hun stance-aanvallen. Tooltips ook als het schermpje op slot
                  staat. Op How you play een knop "What to press" om het schermpje aan of uit te zetten.
- Knoplabels:     FORDER_BTN
- Commando's:     /mh order (bestond al)
- Spel:           Forever

## 29 nov 2026 — Forever: What is what +3 hunter-pet-onderwerpen
- Tag + commit:   geen tag (commit: zie git log, "hunter-pet topics")
- Status:         staat op CurseForge (v5.13.0)
- Mag op de site: nee (nog niet getest, niet uit)
- Speler ziet:    Drie nieuwe uitleg-onderwerpen voor hunters: hoe je je pet trucs leert, welke pet het best is (kat,
                  beer met Swipe), en zeldzame dieren om te temmen (zoals The Rake), met een knop naar de rare-lijst.
- Knoplabels:     FOV_SUB_WIW (titels FWIW_PETTRICKS_T, FWIW_PETBEST_T, FWIW_PETRARE_T)
- Commando's:     geen
- Spel:           Forever

## 29 nov 2026 — Forever: What is what +15 onderwerpen, [?] in Do this now
- Tag + commit:   geen tag (commit: zie git log, "What is what: 15 more topics")
- Status:         staat op CurseForge (v5.13.0)
- Mag op de site: nee (nog niet getest, niet uit). Hoort bij de regel van 28 nov ("What is what").
- Speler ziet:    What is what legt nu ook uit: stats, weapon skill, reputatie, PvP (Honor/Rank Points), raids en de
                  weekreset, Darkmoon tickets en Undermine Reals, groepswoorden (threat, taunt, interrupt), de Tribute run,
                  elite, dispel, durability, Hearthstone/flight masters, gereedschap en skill-ups, Attack/Shoot/Auto Shot,
                  Rogue poisons. In "Do this now" staat een klein [?] achter regels die erbij horen (muis = één zin,
                  klik = de uitleg).
- Knoplabels:     FOV_SUB_WIW (teksten FWIW_<onderwerp>_T/_B)
- Commando's:     geen
- Spel:           Forever

## 29 nov 2026 — Forever: "What to press" met icoontjes
- Tag + commit:   geen tag (commit: zie git log, "What to press icons")
- Status:         staat op CurseForge (v5.13.0)
- Mag op de site: nee (nog niet getest, niet uit)
- Speler ziet:    Het schermpje "What to press" lijkt nu op een actiebalk: kopjes (Keep on / Order now / When needed),
                  elke spell als icoontje met de toets erop, de volgorde met pijltjes, per situatie een icoon met een
                  korte vraag ("Enemy next to you?"); de uitleg in de tooltip. Next klein en grijs onderaan.
- Knoplabels:     FORDER_H_KEEP, FORDER_H_SITU
- Commando's:     /mh order (bestond al)
- Spel:           Forever

## 29 nov 2026 — Forever: knop "Back" in het overzicht
- Tag + commit:   geen tag (commit: zie git log, "Back button")
- Status:         staat op CurseForge (v5.13.0)
- Mag op de site: nee (nog niet getest, niet uit)
- Speler ziet:    Na "Show me" in What is what (of een zoektreffer, of de Now-knop) een knop "Back" links in het
                  overzicht, die je terugbrengt naar waar je was.
- Knoplabels:     FOV_BACK
- Commando's:     geen
- Spel:           Forever

## 29 nov 2026 — Forever: knop "What is what" op de tab Now
- Tag + commit:   geen tag (commit: zie git log, "What is what button")
- Status:         staat op CurseForge (v5.13.0)
- Mag op de site: nee (nog niet getest, niet uit). Hoort bij de regel van 28 nov hieronder.
- Speler ziet:    Op de tab Now (de eerste pagina van het overzicht) een knop "What is what" die de uitlegpagina opent;
                  die staat dus niet meer alleen onder het tandwiel.
- Knoplabels:     FOV_SUB_WIW
- Commando's:     geen
- Spel:           Forever

## 28 nov 2026 — Forever: pagina "What is what"
- Tag + commit:   geen tag (commit: zie git log, "What is what")
- Status:         staat op CurseForge (v5.13.0)
- Mag op de site: nee (nog niet getest, niet uit). Rob wil het daarna OOK op de site (*"allebei"*, via Sparring 28 nov).
- Speler ziet:    Onder het tandwiel van het overzicht een pagina die elk Forever-systeem in een paar zinnen uitlegt
                  (Craftsman's Writs, Waylaid Crates, Merchant's Favor, de handelsgroepen, Coin Pouch, Legacy Points,
                  Camping, Dual Spec, spell ranks, reagents en munitie, Talented en perks, Rested XP, Resurrection
                  Sickness, class quests, Comprehension, Hunter-pets), elk met een knop "Show me" naar de plek in MH,
                  een zoekvak, en vindbaar in de zoekbalk. In How you play (Hunter) een regel welk pet je het best temt.
                  Feiten: alleen wat twee onafhankelijke onderzoeksrondes allebei zeiden.
- Knoplabels:     FOV_SUB_WIW, FWIW_SHOWME (teksten FWIW_<onderwerp>_T/_B)
- Commando's:     geen
- Spel:           Forever

## 28 nov 2026 — Forever: hulp bij Craftsman's Writs
- Tag + commit:   geen tag (commit: zie git log, "Craftsman's Writs")
- Status:         staat op CurseForge (v5.13.0)
- Mag op de site: nee (nog niet getest, niet uit)
- Speler ziet:    Op een writ: wat een writ is (een opdracht van een klant: maak het item, breng het, krijg reputatie en
                  een Coin Pouch; uit Sealed Writs; één keer per dag), wat je moet maken en of je het hebt, de klant en
                  waar die staat, en wat het oplevert (Wowhead). Een venster met de pijl als je een writ krijgt, een regel
                  in Do this now, en in Find de lijst Writ customers. Gegevens: AllTheThings (MIT).
- Knoplabels:     FWRIT_SW, FCITY_CAT_WRITS
- Commando's:     geen voor spelers (/mh writs is onvermeld)
- Spel:           Forever

## 28 nov 2026 — HOTFIX 5.12.1 — STAAT OP CURSEFORGE
- Tag + commit:   v5.12.1 / cb2886b (run 46170108465 groen)
- Status:         staat op CurseForge (bestanden 9873560 Midnight, 9873575 Forever; Release; GEMETEN via de CF-API)
- Mag op de site: ja zodra het op CurseForge staat (Rob via Sparring: *"En ik volg ook hier uiteraard weer je advies."*).
                  Cijferstrook: versie 5.12.1, datum 28 nov 2026. Nieuws hoeft niet: alleen reparaties.
- Speler ziet:    het "What to press"-schermpje (Forever) is na het starten van het spel niet meer leeg; esMX: Blade
                  Flurry heet in de macrotekst "Aluvión de acero".
- Knoplabels:     geen nieuwe
- Commando's:     geen nieuwe
- Spel:           Forever

## 28 nov 2026 — RELEASE 5.12.0 (alle regels van 27 en 28 nov hieronder) — STAAT OP CURSEFORGE
- Tag + commit:   v5.12.0 / 4c7eb22 (run 46152707584 groen)
- Status:         staat op CurseForge (bestanden 9870104 Midnight, 9870179 Forever; Release; GEMETEN via de CF-API)
- Mag op de site: ja zodra het op CurseForge staat (Rob via Sparring: *"Go"*). Nieuws voor de homepage:
                  `docs/CURSEFORGE_5.12.0.md` (= `RELEASE_NOTES.md`). Cijferstrook: versie 5.12.0, datum 28 nov 2026.
- Speler ziet:    alles van 27 en 28 nov hieronder (levend blok + volgorde-schermpje, "lvl" overal, toetswissel,
                  Druid/Rogue/Warrior-toetsen, Skill up-route, reagents/munitie, tassen, één venster tegelijk,
                  Venomstones, Cenarion-tip).
- Knoplabels:     zie de regels hieronder; nieuw: FORDER_SW, FORDER_LOCK_SW, FBLOCK_SWAP_SW, SET_WINSEVERAL_TITLE
- Commando's:     /mh order (nieuw), verder zie hieronder
- Spel:           allebei

## 28 nov — Forever: het volgorde-schermpje
- Tag + commit:   geen tag (commit: zie git log, "order panel")
- Status:         staat op CurseForge (uit in 5.12.0, volgens de release-regel erboven; rechtgezet 2 dec)
- Mag op de site: nee (nog niet getest, niet uit)
- Speler ziet:    Een klein schermpje links op je scherm met wat je indrukt: je volgorde met de toetsen, wat je doet bij
                  weinig health of mana, wat je nu bij je trainer kunt leren en wat je hierna krijgt. Zelf te slepen,
                  vast te zetten en met Shift+scroll groter of kleiner. Vanzelf aan onder level 10, daarboven zelf aan
                  te zetten. Alleen tekst, ook in gevecht.
- Knoplabels:     FORDER_SW, FORDER_LOCK_SW
- Commando's:     /mh order
- Spel:           Forever

## 28 nov — Forever toetsenblok: Hunter's Mark op 1 vanaf level 6
- Tag + commit:   geen tag (commit: zie git log, "key swap")
- Status:         staat op CurseForge (uit in 5.12.0, volgens de release-regel erboven; rechtgezet 2 dec)
- Mag op de site: nee (nog niet getest, niet uit)
- Speler ziet:    Hunter: vanaf Hunter's Mark (level 6) zit Hunter's Mark op toets 1 en Auto Shot op Shift-Z (Serpent
                  Sting en Arcane Shot zetten Auto Shot vanzelf aan). MH zegt het één keer met een grote melding.
                  Schakelaar om het uit te zetten. Sinds stap (b) ook: Mage (Arcane Blast op 1, Fireball naar Ctrl-2),
                  Rogue (Mutilate/Hemorrhage op 1, Sinister Strike naar 3), Shaman (Stormstrike op 1, Lightning Bolt
                  naar 3), steeds pas met dat talent. Hunter in het spel getest door Rob (28 nov).
- Knoplabels:     FBLOCK_SWAP_SW
- Commando's:     /mh block
- Spel:           Forever

## 28 nov — Midnight Codex: Venomstones met aantallen per content
- Tag + commit:   geen tag (commit: zie git log, "Venomstone counts")
- Status:         staat op CurseForge (uit in 5.12.0, volgens de release-regel erboven; rechtgezet 2 dec)
- Mag op de site: ja voor de feiten zelf (Blizzard, hotfix 24 nov, artikel 24307310; Rob: "Venomstones A"), de MH-kaart
                  is nog niet uit
- Speler ziet:    Codex → Ascendant Venomstones: Mythic raid boss 4, Heroic 2, Mythic+ +10/+14/+18 = 1/2/3, Bountiful
                  Coffer (Tier 11) 1, Nightmare Prey-kist 1. Over de prijs (10) zegt dat artikel niets.
- Knoplabels:     CODEX_VENOMSTONE_TITLE (titel)
- Commando's:     geen
- Spel:           Midnight

## 28 nov — Forever How you play: "Until level X" voor nieuwe characters
- Tag + commit:   geen tag (commit: zie git log, "Until level X")
- Status:         staat op CurseForge (uit in 5.12.0, volgens de release-regel erboven; rechtgezet 2 dec)
- Mag op de site: nee (nog niet getest, niet uit)
- Speler ziet:    Zit je onder het level waarop je rol begint (bv. een Hunter onder 10: de pet), dan staat bovenaan
                  How you play → Start een blokje met je toetsen van nu en een volgorde die nu al werkt. Het blokje
                  verdwijnt vanzelf op dat level.
                  Sinds later op 28 nov: elk character onder 10 krijgt het blokje, het groeit mee per level (Now /
                  Order now / Next), en het zegt welke nieuwe spell je nu al bij je trainer kunt leren, met de toets en
                  hoeveel geld je nog mist ("kill a few enemies and loot them"). Hunter, priest en warlock getest door
                  Rob (28 nov); de trainer-regel ook (warrior, 28 nov).
- Knoplabels:     FHOWTO_EARLY_TITLE_FMT (titel, geen knop)
- Commando's:     /mh play
- Spel:           Forever

## 28 nov — Forever reputatie: Cenarion Circle-tip
- Tag + commit:   geen tag / fd2b98f
- Status:         staat op CurseForge (uit in 5.12.0, volgens de release-regel erboven; rechtgezet 2 dec)
- Mag op de site: nee (niet uit)
- Speler ziet:    Bij Cenarion Circle staat nu: quests in Silithus; het steeds opnieuw inleveren van Encrypted Twilight
                  Text staat in Forever uit (Blizzard, 25 nov). Staat er op de site nog de oude manier, dan klopt die niet.
- Knoplabels:     FREP_HOW_CENARION (tekst)
- Commando's:     geen
- Spel:           Forever

## 27 nov — Forever Skill up: de route eenvoudig uitgelegd
- Tag + commit:   geen tag (commit: zie git log, "Skill up route eenvoudiger")
- Status:         staat op CurseForge (uit in 5.12.0, volgens de release-regel erboven; rechtgezet 2 dec)
- Mag op de site: nee (nog niet getest, niet uit)
- Speler ziet:    De route naar 300 begint nu met een balk (jouw skill van 300, streepjes waar je een nieuwe rang leert),
                  één grote regel met wat je nu doet, en wat er daarna komt. De lange lijst staat achter een knop.
- Knoplabels:     FSROUTE_BTN_WHOLE, FSROUTE_BTN_LIST_SHOW, FSROUTE_BTN_LIST_HIDE
- Commando's:     /mh skillup
- Spel:           Forever

## 27 nov 2026 — Forever: class reagents en munitie, met de dichtstbijzijnde verkoper
- Tag + commit:   geen tag / (zie git log, 27 nov)
- Status:         staat op CurseForge (uit in 5.12.0, volgens de release-regel erboven; rechtgezet 2 dec)
- Mag op de site: nee (nog niet in een release, nog niet door Rob getest)
- Speler ziet:    Do this now zegt het als je een reagent voor een spell die je kent mist of bijna op hebt (runes,
                  Ankh, symbols, seeds …) of als je munitie onder een stapel zakt, met de dichtstbijzijnde verkoper.
                  In Find nieuwe lijsten Reagent / Arrow / Bullet met een pijl naar de verkoper.
- Knoplabels:     FCVEND_CAT_REAGENT, FCVEND_CAT_ARROWS, FCVEND_CAT_BULLETS, FCVEND_SW
- Commando's:     /mh vendor reagent | arrows | bullets, /mh vendor reagents on|off
- Spel:           Forever

## 27 nov 2026 — Forever: melding voor een bruikbare of grotere tas
- Tag + commit:   geen tag / (zie git log, 27 nov)
- Status:         staat op CurseForge (uit in 5.12.0, volgens de release-regel erboven; rechtgezet 2 dec)
- Mag op de site: nee (nog niet in een release, nog niet door Rob getest)
- Speler ziet:    Ligt er een tas in je tassen die je kunt omdoen (lege tasplek) of die groter is dan je kleinste tas,
                  dan zegt Do this now dat, met één knop om hem om te doen of te wisselen. Ook een regel in de tooltip.
- Knoplabels:     FBAGUP_BTN_PUT, FBAGUP_BTN_SWAP, FBAGUP_SW
- Commando's:     /mh bagfull bags on|off
- Spel:           Forever

## 27 nov 2026 — Forever: hele beroepsroute 1-300 + Dual Spec-waarschuwing
- Tag + commit:   geen tag / (zie git log, 27 nov)
- Status:         staat op CurseForge (uit in 5.12.0, volgens de release-regel erboven; rechtgezet 2 dec)
- Mag op de site: nee (nog niet in een release, nog niet door Rob getest)
- Speler ziet:    In Skill up een knop voor de hele route tot 300: elke stap vanaf je skill, wanneer je naar de trainer
                  moet, en één boodschappenlijst voor de rest. Bij het Dual Spec-advies: "wisselen kan je action bars
                  veranderen" (spelersmeldingen).
- Knoplabels:     FSROUTE_BTN_WHOLE, FSROUTE_BTN_NEXT
- Commando's:     /mh skillup
- Spel:           Forever

## 26 nov 2026 — RELEASE 5.11.0 (alle regels van 26 nov hieronder) — STAAT OP CURSEFORGE
- Tag + commit:   v5.11.0 / ce0ad85 (run 45891560799 groen)
- Status:         staat op CurseForge (bestanden 9833686 Midnight, 9833709 Forever; Release; GEMETEN via de CF-API)
- Mag op de site: ja (Rob via Sparring: *"release 5.11.0 en duidelijk maken als mensen de eerste keer opstarten wat er
                  verandert is :)"*). Nieuws voor de homepage: `docs/CURSEFORGE_5.11.0.md` (= `RELEASE_NOTES.md`).
                  Cijferstrook: versie 5.11.0, datum 26 nov 2026.
- Speler ziet:    alles van 26 nov hieronder (klikkaart + print, klik-heals Forever, reisplanner met flight paths en
                  routepaneel, class quests, rares, na je dood, gear-%, Your race, bedanken na gevecht, Move, toetsblok).
- Knoplabels:     zie de regels hieronder
- Commando's:     /mh clickcard (nieuw), verder zie hieronder
- Spel:           allebei

## 26 nov 2026 — Forever: de volledige naam in `char=` (voor- en achternaam i.p.v. alleen de voornaam)
- Tag + commit:   v5.11.0 / ce0ad85 (git log 26 nov, "whole name")
- Status:         staat op CurseForge (v5.11.0)
- Mag op de site: ja; "nieuw" pas bij "staat op CurseForge"
- Speler ziet:    Op de spiekbrief staat "Which click heals what · <voornaam achternaam>", niet meer alleen de
                  voornaam. Rob: *"Dus dan moet hier ook wel de achternaam bij komen."*
                  🔴 Geen echte characternaam van Rob in publieke site-tekst; gebruik een voorbeeld als "Anna Example".
- Knoplabels:     geen nieuwe
- Commando's:     geen nieuwe
- Spel:           Forever (Midnight ongewijzigd: daar is het 2e deel de realm)
- Contract:       geen nieuw veld: `char=` bevat nu de hele naam, met een spatie. Check alleen of de site `char` ergens
                  als sleutel zonder spatie gebruikt (de lijst "dit apparaat onthoudt elk character"): een oude code met
                  alleen de voornaam en een nieuwe met de hele naam zijn twee items; dat is goed, de oude mag weg.

## 26 nov 2026 — Forever-macro's in de toetsblok-code dragen nu hun spell
- Tag + commit:   v5.11.0 / ce0ad85 (git log 26 nov, "MH macros carry their spell")
- Status:         staat op CurseForge (v5.11.0)
- Mag op de site: ja (parser/blad); "nieuw" pas bij "staat op CurseForge"
- Speler ziet:    Op de spiekbrief staan bij een Forever-character nu de spells achter MH's macro's (Wrath, Moonfire …),
                  niet meer een leeg vak.
- Knoplabels:     geen nieuwe
- Commando's:     geen nieuwe
- Spel:           Forever
- Contract:       een regel `A|1|KEYBLOCK_T_MAIN|macro|5176|Wrath`: kind = macro, MET id (de spell die de macro cast) en de
                  clientnaam. Toon hem als die spell (icoon via id). `macro||<naam>` zonder id blijft bestaan: de speler's
                  eigen macro, of een oude code.

## 26 nov 2026 — Toetsblok-code draagt nu ook je klik-heals (`clicks=` + K-regels) — SITE-WERK NODIG
- Tag + commit:   v5.11.0 / ce0ad85 (zie git log, 26 nov, "cheat sheet carries the clicks")
- Status:         staat op CurseForge (v5.11.0)
- Mag op de site: ja, de PARSER en het printblad mogen al (oude codes en codes zonder klikken blijven gewoon werken);
                  als "nieuw" melden pas bij "staat op CurseForge". Rob (via Sparring): *"Zodat ik een printout, fysieke
                  printout kan hebben. Die ik naast me kan leggen."*
- Speler ziet:    De klikkaart heeft een knop "Print (website)". Die opent dezelfde code als het toetsblok (`/mh block
                  export`), nu met je klik-heals erin. Plakken op /keyblock/ geeft één spiekbrief: toetsen + "Clicks on
                  your group".
- Knoplabels:     FCARD_PRINT (nieuw), KEYBLOCK_BTN_EXPORT (bestond)
- Commando's:     /mh block export (bestond), /mh clickcard export (nieuw, zelfde code)
- Spel:           allebei (Forever: DandersFrames-profiel of MH's indeling; Midnight: DandersFrames of ClickCast-indeling)
- Contract:       header-veld `clicks=<df|mh|none>`; na de toetsregels `# click|mouse|source|kind|id|name|extra` en regels
                  `K|MOUSE-[ALT-|CTRL-|SHIFT-]<L|R|M>|<source>|<spell|target|menu|macro|notyet|…>|<id>|<naam>|<extra>`.
                  extra = rank-tekst van de client ("Rank 3"; leeg in Midnight) of bij notyet "level 20" / talent / quest.
                  Eerste regel blijft "MH-KEYBLOCK 1". Bron: KeyBlock.lua (commentaar boven BuildKeyBlockExport).

## 26 nov 2026 — Forever: class quest wijst naar het dichtstbijzijnde gebied; item-tooltip met je andere characters
- Tag + commit:   v5.11.0 / ce0ad85 (commits van die dag)
- Status:         staat op CurseForge (v5.11.0)
- Mag op de site: ja (v5.11.0 staat op CurseForge; Rob: "release 5.11.0")
- Speler ziet:    Een class-queststap waar je beesten moet doden of iets moet verzamelen dat op meer plekken te vinden is,
                  wijst naar het gebied dat je het snelst bereikt ("3 areas, this one is nearest"). Muis op een stap die
                  een item vraagt (Earthroot): de tooltip van het spel, hoeveel je hebt, en welke andere characters het
                  hebben en of ze het je kunnen mailen (met Syndicator). *(tooltip getest door Rob)*
- Knoplabels:     FCQ_AREAS_FMT, FCQ_TIP_HAVE_FMT, FCQ_TIP_ALTS_HEAD
- Commando's:     geen nieuwe
- Spel:           Forever

## 26 nov 2026 — Forever: venster na je dood
- Tag + commit:   v5.11.0 / ce0ad85 (3969613, fix 66cd4e2, 9b835ee)
- Status:         staat op CurseForge (v5.11.0)
- Mag op de site: ja (v5.11.0 staat op CurseForge; Rob: "release 5.11.0")
- Speler ziet:    Ga je dood, dan zegt een venster hoe ver je lijk is en hoe lang je als geest loopt (telt af), of het
                  de moeite is om terug te lopen, en wat de Spirit Healer op jouw level kost (Resurrection Sickness-minuten
                  en 25% durability). Knop: pijl naar je lijk. Wegklikken = weg voor die dood. *(getest door Rob: venster
                  + pijl werken, Druid 15)*
- Knoplabels:     FDEATH_HEAD, FDEATH_ARROW, FDEATH_SW
- Commando's:     geen voor spelers (/mh ghost is onvermeld)
- Spel:           Forever

## 26 nov 2026 — Forever: rare-venster, rare in 3D, en wat jij uit een rare lootte
- Tag + commit:   v5.11.0 / ce0ad85 (rare-venster: commit van die dag; 3D edfaa3b; loot 9b835ee)
- Status:         staat op CurseForge (v5.11.0)
- Mag op de site: ja (v5.11.0 staat op CurseForge; Rob: "release 5.11.0")
- Speler ziet:    Komt een rare in beeld (naamplaatje, target, muis), dan een klein venster met naam, level, zone en
                  waarom hij de moeite is, met knoppen Target / Show in Find / Waypoint, en de rare draaiend in 3D. In
                  Find draait de rare naast het venster als je de muis op zijn naam zet. MH onthoudt zelf wat jij uit een
                  rare lootte: "Your loot (N kills): …" — een telling van jouw kills, geen dropkans.
- Knoplabels:     FRALERT_SW, FRALERT_TARGET, FRALERT_FIND, FRALERT_WAY, FRARE_LOOT_FMT
- Commando's:     /mh rares (on, off, test, why)
- Spel:           Forever

## 26 nov 2026 — Forever: klikkaart (welke klik welke heal is)
- Tag + commit:   v5.11.0 / ce0ad85 (commits van die dag, laatste b96bbbb)
- Status:         staat op CurseForge (v5.11.0)
- Mag op de site: ja (v5.11.0 staat op CurseForge; Rob: "release 5.11.0")
- Speler ziet:    Een grafische kaart met een muis: welke heal of dispel op links, rechts, middel en met Shift/Ctrl/Alt
                  staat, live uit DandersFrames (of MH's eigen indeling). Houd je Shift/Ctrl/Alt in, dan licht die laag op.
                  Staat ook in Midnight (knop op de speelkaart). Zegt ook welke spell je nog niet hebt en waar je hem leert.
- Knoplabels:     FCARD_OPEN, FCARD_FADE_SW
- Commando's:     /mh clickcard
- Spel:           allebei

## 26 nov 2026 — Forever: reisplanner — routepaneel, "MH: fly here" op de vliegkaart, boten en zeppelins op hun klok
- Tag + commit:   v5.11.0 / ce0ad85 (commits van die dag)
- Status:         staat op CurseForge (v5.11.0)
- Mag op de site: ja (v5.11.0 staat op CurseForge; Rob: "release 5.11.0")
- Speler ziet:    Naast de pijl staan de stappen van je route (lopen, vliegen, boot, teleport) met de tijd. Op de
                  vliegkaart van de flight master staat een ring om de plek waar MH je heen wil sturen ("MH: fly here").
                  MH leert je echte vluchttijden en wanneer boten en zeppelins vertrekken, en rekent daar mee.
- Knoplabels:     FROUTE_SW, FTRAVEL_MAP_HERE
- Commando's:     /mh travel
- Spel:           Forever

## 26 nov 2026 — Forever: heals met een klik op DandersFrames; Midnight-commando's weg uit Forever; 5 instellingen erbij
- Tag + commit:   v5.11.0 / ce0ad85 (commit: deze regel)
- Status:         staat op CurseForge (v5.11.0)
- Mag op de site: ja (v5.11.0 staat op CurseForge; Rob: "release 5.11.0")
- Speler ziet:    Forever: met DandersFrames zet MH je heals, dispels en res op muisklikken op je groepsframes (Druid,
                  Priest, Paladin, Shaman), en werkt dat bij als je een spell leert; linksklik blijft standaard target.
                  Commando's die alleen in Midnight werken staan niet meer in de Forever-lijst. In Quiet helpers ook:
                  buff-icoon, upgrade-melding, pijlgrootte en meters, minimap-icoon, quick bar.
- Knoplabels:     FCLICK_SW, FCLICK_KEEP_SW, FCLICK_HEAD, CMD_MIDNIGHT_ONLY_FMT
- Commando's:     /mh clickheal
- Spel:           Forever

## 26 nov 2026 — castbalken te verplaatsen met Move; cast-waarschuwing vindbaar in Forever
- Tag + commit:   v5.11.0 / ce0ad85 (commit: deze regel)
- Status:         staat op CurseForge (v5.11.0)
- Mag op de site: ja (v5.11.0 staat op CurseForge; Rob: "release 5.11.0")
- Speler ziet:    De Move-schakelaar geeft geen foutmelding meer en kan nu ook de castbalken van de waarschuwing voor
                  gevaarlijke casts verplaatsen (met voorbeeldbalken). In Forever staan de schakelaars van die
                  waarschuwing nu in Quiet helpers (kopje Combat warnings) en in de zoekbalk.
- Knoplabels:     MOVE_EL_SAFETY_BARS, SET_SEC_COMBAT, SET_CS_TOGGLE_TITLE, SET_CS_BARS_TITLE, SET_CS_IMPORTANT_TITLE,
                  SET_CS_SPEAK_TITLE, SET_CS_PREVIEW
- Commando's:     /mh move, /mh move why
- Spel:           allebei (Move); Forever (Quiet helpers)

## 26 nov 2026 — Forever: flight paths in de route + "zo kom je er" op het class-questkaartje
- Tag + commit:   v5.11.0 / ce0ad85 (commit: deze regel)
- Status:         staat op CurseForge (v5.11.0)
- Mag op de site: ja (v5.11.0 staat op CurseForge; Rob: "release 5.11.0")
- Speler ziet:    Elke pijl in Forever kan nu ook vliegen: "the flight master in Orgrimmar: fly to Thunder Bluff" en de
                  pijl wijst eerst naar die flight master. Alleen naar flight points die jouw character kent. Het
                  class-questkaartje zegt onder de plek hoe je er komt ("The way there: …, about N min").
                  Oath of Light (Holy Paladin) duurt nu 1 uur in de uitleg (Blizzard-hotfix 25 nov).
- Knoplabels:     FTRAVEL_FLY_FMT, FTRAVEL_FLY_IN_FMT, FTRAVEL_WALK_FMT, FWEAP_ROUTE_LABEL
- Commando's:     /mh travel (noemt nu ook je bekende flight points)
- Spel:           Forever

## 26 nov 2026 — Forever: trainerpijl op reistijd (Teleport: Moonglade, boten, zeppelins)
- Tag + commit:   v5.11.0 / ce0ad85 (commit: deze regel)
- Status:         staat op CurseForge (v5.11.0)
- Mag op de site: ja (v5.11.0 staat op CurseForge; Rob: "release 5.11.0")
- Speler ziet:    De pijl naar je trainer kiest de trainer die je het snelst bereikt en zegt de weg: "cast Teleport:
                  Moonglade" voor een Druid, of de zeppelin/boot, met "about N min". Ook trainers op een ander continent.
                  18 trainers erbij (o.a. Loganaar in Moonglade).
- Knoplabels:     FTRAIN_MIN_FMT
- Commando's:     /mh trainer go, /mh trainer check
- Spel:           Forever

## 26 nov 2026 — Forever: "Your race" in How you play
- Tag + commit:   v5.11.0 / ce0ad85 (commit: deze regel)
- Status:         staat op CurseForge (v5.11.0)
- Mag op de site: ja (v5.11.0 staat op CurseForge; Rob: "release 5.11.0")
- Speler ziet:    Onderaan tab Start van How you play een blok "Your race: Tauren" (of jouw ras): wat je race
                  abilities doen, en daaronder alleen wat er voor jouw class bij komt. Alle 10 rassen, ook Skyborne.
- Knoplabels:     FRACE_TITLE_FMT, FRACE_FORCLASS_FMT
- Commando's:     /mh play
- Spel:           Forever

## 26 nov 2026 — Forever: Gear check enchants: Legs erbij en vanzelf bijwerken
- Tag + commit:   v5.11.0 / ce0ad85 (commit: deze regel)
- Status:         staat op CurseForge (v5.11.0)
- Mag op de site: ja (v5.11.0 staat op CurseForge; Rob: "release 5.11.0")
- Speler ziet:    De Gear check naast het character-venster toont nu ook Legs (armor kits). Head, Shoulder, Waist en
                  Ranged alleen als er iets op zit. Zet je een enchant of kit op wat je draagt, dan werkt het venster
                  meteen bij.
- Knoplabels:     FENCH_TITLE, FENCH_NONE
- Commando's:     /mh enchant
- Spel:           Forever

## 25 nov 2026 — RELEASE 5.10.0, staat op CurseForge (alle regels hieronder van 25 nov, ná 5.9.1)
- Tag + commit:   v5.10.0 / 154e195
- Status:         staat op CurseForge (bestanden 9816083 Midnight, 9816110 Forever; Release)
- Mag op de site: ja (Rob via Sparring: "breng 5.10.0 maar uit 🙂 , mee eens ?")
- Speler ziet:    Which weapon? (alle 9 classes), How you play in tabbladen, andere characters in tooltips (beide
                  games), Gear check enchants, betere "better than what you wear" (enchant, spell damage, healing),
                  Warlock-stats, taunts op de muis, toetsenblok-intro-fix. Tekst: docs/CURSEFORGE_5.10.0.md.
- Knoplabels:     FALT_SW, FENCH_SW, FHOWTO_TAB_START (… _KEYS, _GEAR, _GROUP, _LEVELS), FWADV_TITLE_FMT, FCHARS_BANK_ON
- Commando's:     /mh play, /mh alttip, /mh alttip bank <naam>, /mh mouseover on
- Spel:           allebei (tooltips + toetsenblok-fix) / Forever (de rest)

## 25 nov 2026 — Forever: Warlock-stats: spell damage, dan Intellect en Spirit
- Tag + commit:   v5.10.0
- Status:         staat op CurseForge (v5.10.0)
- Mag op de site: ja, zodra 5.10.0 op CurseForge staat (zie de release-regel bovenaan)
- Speler ziet:    Voor een Warlock (elke richting) zegt MH: spell damage eerst, dan Intellect en Spirit even belangrijk.
                  Stamina is geen hoofdstat meer; het beslist alleen tussen twee gelijke items. De groene
                  "better"-regel rekent zo.
- Knoplabels:     FWADV_WLK_7
- Commando's:     /mh play
- Spel:           Forever

## 25 nov 2026 — Forever: "How you play" in tabbladen
- Tag + commit:   v5.10.0
- Status:         staat op CurseForge (v5.10.0)
- Mag op de site: ja, zodra 5.10.0 op CurseForge staat (zie de release-regel bovenaan)
- Speler ziet:    How you play is geen lange lap meer: links tabbladen Start, Your keys, Weapon & stats, Group en
                  Levels, met de kopjes van het open tabblad eronder. Het onthoudt je laatste tabblad. Lege tabbladen
                  staan er niet. De tekst zelf is niet veranderd, alleen verdeeld. *(getest door Rob, 25 nov)*
- Knoplabels:     FHOWTO_TAB_START, FHOWTO_TAB_KEYS, FHOWTO_TAB_GEAR, FHOWTO_TAB_GROUP, FHOWTO_TAB_LEVELS, FHOWTO_STATS_HEAD
- Commando's:     /mh play, /mh howtotabs
- Spel:           Forever

## 25 nov 2026 — Forever: "Which weapon?" voor alle 9 classes (Fable-controle verwerkt 25 nov)
- Tag + commit:   v5.10.0
- Status:         staat op CurseForge (v5.10.0)
- Mag op de site: ja, zodra 5.10.0 op CurseForge staat (zie de release-regel bovenaan)
- Speler ziet:    In How you play een blok "Which weapon? (Druid)": in Bear en Cat Form telt de damage per second van je
                  wapen; een tweehander wint bijna altijd; wat Strength en Agility doen; casten en healen; welke
                  tweehanders je al kunt en waar je de rest leert (leraar van jouw kant). De stats-zin in Do this now
                  noemt eerst weapon damage per second (Feral/Bear) of spell damage/healing (Balance/Restoration).
- Knoplabels:     FWADV_TITLE
- Commando's:     /mh play, /mh weapons
- Spel:           Forever

## 25 nov 2026 — Forever: Gear check: enchants naast je character-venster
- Tag + commit:   v5.10.0
- Status:         staat op CurseForge (v5.10.0)
- Mag op de site: ja, zodra 5.10.0 op CurseForge staat (zie de release-regel bovenaan)
- Speler ziet:    Naast het character-venster per vakje dat een enchant kan krijgen de enchant, of "no enchant". Voor een
                  enchanter ook "you can make this yourself". Onder Now: hoeveel vakjes geen enchant hebben, en je toets
                  voor het character-venster (geen knop: die gaf een taint-fout, 25 nov weggehaald). Venster en enchant-
                  namen *(getest door Rob)*.
- Knoplabels:     FENCH_TITLE, FENCH_KEY_FMT, FENCH_SW
- Commando's:     /mh enchant
- Spel:           Forever

## 25 nov 2026 — tooltip: welke van je andere characters een recept of materiaal kan gebruiken
- Tag + commit:   v5.10.0
- Status:         staat op CurseForge (v5.10.0)
- Mag op de site: ja, zodra 5.10.0 op CurseForge staat (zie de release-regel bovenaan)
- Speler ziet:    Op een recept: je andere characters met dat beroep, met hun skill (Forever ook "needs 50", "can learn
                  it", "knows it"). Op een materiaal: welke andere characters een beroep hebben dat het gebruikt. Op een
                  BoE wapen of harnas: wie het kan dragen, vanaf welk level, en of het item level hoger is dan wat dat
                  character draagt (geen "beter" op stats). Alleen voor items die je kunt versturen. Eigen schakelaar.
                  Sinds 25 nov (Forever): alleen characters op je eigen realm; de andere factie apart achteraan
                  ("can't mail", door Rob gemeten); geen regel bij grijze gear. Materiaal- en recept-tooltip *(getest door Rob)*.
                  Bank-characters: markeer ze (Forever: knop "Bank" in Characters) en ze vallen weg bij gear.
- Knoplabels:     FALT_SW, FCHARS_BANK_OFF, FCHARS_BANK_ON
- Commando's:     /mh alttip, /mh alttip on|off, /mh alttip bank <naam>
- Spel:           allebei

## 25 nov 2026 — spiekbrief-code MH-KEYBLOCK: `layout=` en `game=` (afgesproken met de site-chat)
- Tag + commit:   v5.10.0
- Status:         staat op CurseForge (v5.10.0)
- Mag op de site: ja, het 12 × 4-raster mag live zodra het werkt: de site leest beide formaten (met en zonder `layout=`)
- Speler ziet:    De spiekbrief op de site toont het toetsenblok zoals de speler het heeft, ook 12 × 4.
                  Contract: regel 2 eindigt op `;layout=old|12x4;game=midnight|forever`; eerste regel blijft "MH-KEYBLOCK 1".
                  Zonder `layout=`: 12x4 als er een A|Q/E/R/F-regel of een CTRL-key behalve CTRL-1/2/3 is (niet Z X C V
                  op A: het oude blok heeft die ook). Uitleg in Modules/KeyBlock.lua boven BuildKeyBlockExport.
- Knoplabels:     KEYBLOCK_T_FORM4, KEYBLOCK_T_BANDAGE, KEYBLOCK_T_MANAPOT, KEYBLOCK_T_COMBATPOT, KEYBLOCK_T_TRINKET2 (nieuwe taken in 12 × 4)
- Commando's:     /mh block export
- Spel:           allebei

## 25 nov 2026 — Forever: taunts op de muis (Growl, Taunt, Mocking Blow, Distracting Shot)
- Tag + commit:   geen tag (commit: 1769f5f)
- Status:         staat op CurseForge (v5.10.0)
- Mag op de site: ja, zodra 5.10.0 op CurseForge staat (zie de release-regel bovenaan)
- Speler ziet:    Met `/mh mouseover on` gaat je taunt naar de vijand onder je muis, anders naar je target.
- Knoplabels:     geen nieuwe
- Commando's:     /mh mouseover on|off
- Spel:           Forever

## 25 nov 2026 — release 5.9.1 (staat op CurseForge)
- Tag + commit:   v5.9.1 / f372713. Release-run GitHub 45578909374: geslaagd (Retail + Forever + verify). CF-API 25 nov
                  ~08:55 UTC: MidnightHelper-v5.9.1.zip (id 9807222, 12.0.7-12.1.7) en MidnightHelper-v5.9.1-forever.zip
                  (id 9807230, 1.60.1), allebei releaseType 1, status 4. GitHub-release: beide zips. Wago: upload
                  "Success!" in het run-log (Retail en Forever), niet apart nagemeten.
- Status:         staat op CurseForge
- Mag op de site: ja, zodra het op CurseForge staat (Rob via Sparring, letterlijk: "release 5.9.1")
- Speler ziet:    Midnight: het toetsenblok 12 × 4 (getest door Rob). Knop Layout om te wisselen (getest door Rob).
                  Forever: Ctrl+Shift+klik = Disenchant (getest door Rob), buff-knop op jezelf (getest door Rob), geen
                  "runs out soon" bij een sterkere buff van een ander, iconen volgen je vorm (getest door Rob).
                  Tekst: `docs/CURSEFORGE_5.9.1.md`.
- Knoplabels:     KEYBLOCK_STYLE_BTN_FMT, KEYGUIDE_BTN, FOV_Q_DISENCHANTCLICK, KEYBLOCK_BTN_UPDATE
- Commando's:     /mh block
- Spel:           allebei

## 25 nov 2026 — Forever: Ctrl+Shift+klik op een item in je tas = Disenchant
- Tag + commit:   v5.9.1
- Status:         staat op CurseForge
- Mag op de site: ja, zodra 5.9.1 op CurseForge staat (Rob testte het 25 nov: *"Dus daar ben ik blij mee."*)
- Speler ziet:    Voor enchanters: hou Ctrl+Shift ingedrukt en klik op een wapen of armor in je tas (Blizzard-tassen of
                  Baganator): MH disenchant het. De tooltip zegt het als het kan. Nooit in een gevecht; zonder Ctrl+Shift
                  werkt je tas gewoon. Eigen schakelaar. Prospecting/Milling: later.
- Knoplabels:     FOV_Q_DISENCHANTCLICK, FDE_CLICK_HINT
- Commando's:     /mh disenchant, /mh disenchant click on|off
- Spel:           Forever

## 24 nov 2026 — Midnight: toetsenblok "12 × 4" (net als in Forever)
- Tag + commit:   v5.9.1
- Status:         staat op CurseForge
- Mag op de site: ja, zodra 5.9.1 op CurseForge staat (Rob testte het 25 nov op zijn Prot Paladin: *"werkt ook keurig"*)
- Speler ziet:    Ook in Midnight een tweede indeling voor het toetsenblok: dezelfde 12 toetsen 1-4, Q E R F, Z X C V op
                  elke balk, met per toets dezelfde taak voor elke spec. Healers: noodheal op C, gewone heals op 1/2/3.
                  Ctrl: combat potion, health potion, healthstone, twee trinkets. Wisselen met de knop Layout; extra:
                  5 = interact, Shift+Spatie = willekeurige favoriete mount. Het oude blok blijft de standaard.
                  ⚠️ De site-pagina #keys12 ("Why these keys?") beschrijft de Forever-versie; Midnight heeft een eigen
                  Ctrl-rij en healer-regel (KEYGUIDE_*_MN).
                  📌 `data/keyblock_specs.json` (het STANDAARD/oude blok per spec) is opnieuw gemaakt: de rol-data kreeg
                  resurrects, Warrior-stances en Paladin-aura's (op Ctrl-1/2/3) en een paar spec-correcties.
- Knoplabels:     KEYBLOCK_STYLE_BTN_FMT, KEYGUIDE_BTN, KEYEXTRA_YES
- Commando's:     /mh block style 12x4|old, /mh block extras on|off
- Spel:           Midnight (Forever had het al)

## 24 nov 2026 — toetsenblok: knop "Layout" om te wisselen tussen oud en 12 × 4
- Tag + commit:   v5.9.1
- Status:         staat op CurseForge
- Mag op de site: ja, zodra 5.9.1 op CurseForge staat (Rob testte de knop 25 nov, Midnight en Forever)
- Speler ziet:    In het toetsenblok-venster een knop "Layout: …": één klik (na een vraag) wisselt tussen het oude blok
                  en 12 × 4 en zet het blok meteen opnieuw neer. Nog eens klikken = terug. Eerst alleen Forever.
- Knoplabels:     KEYBLOCK_STYLE_BTN_FMT, KEYBLOCK_SWITCH_YES
- Commando's:     geen nieuwe (/mh block style blijft)
- Spel:           Forever (Midnight volgt met 12 × 4 voor Midnight)

## 24 nov 2026 — release 5.9.0 (staat op CurseForge)
- Tag + commit:   v5.9.0 / 1bdc468. Release-run GitHub 45451928608: geslaagd (Retail + Forever + verify). CF-API 24 nov
                  17:53 UTC: MidnightHelper-v5.9.0.zip (id 9795543, 12.0.7-12.1.7) en MidnightHelper-v5.9.0-forever.zip
                  (id 9795583, 1.60.1), allebei releaseType 1, status 4. GitHub-release: beide zips.
- Status:         staat op CurseForge
- Mag op de site: ja, zodra het op CurseForge staat (Rob via Sparring 24-11, letterlijk: "release 5.9.0")
- Speler ziet:    Forever: toetsenblok 12 × 4 (schakelaar, oud blok blijft standaard) met "Why these keys?", 5 = interact
                  en Shift+Spatie = mount, How you play met je eigen toetsen, Do this now (upgrades, How you play-knop,
                  vrije tasplekken, voortgang), groepsbord met buffs en consumables, QuestieDB-hulp, en fixes.
- Knoplabels:     KEYGUIDE_BTN, KEYBLOCK_MISMATCH_FIX, KEYEXTRA_YES, FWEAR_BTN, FWEAR_SKIP, FCONS_TITLE, SET_FOREVER_QDB_TITLE
- Commando's:     /mh block style 12x4, /mh block extras on|off, /mh readyboard, /mh readyboard auto on|off
- Spel:           Forever (Midnight: niets nieuws voor spelers)

## 24 nov 2026 — 12 × 4: extra toetsen (5 = interact, Shift+Spatie = mount)
- Tag + commit:   v5.9.0 (commit "Forever 12x4 extra keys", 4fa1da0)
- Status:         staat op CurseForge
- Mag op de site: nee (nog niet in het spel getest)
- Speler ziet:    Met de indeling 12 × 4 vraagt MH één keer of 5 "Interact With Target" mag worden (een toets die je er
                  al voor had blijft werken) en Shift+Spatie je snelste mount. Altijd terug te draaien.
- Knoplabels:     KEYEXTRA_YES, KEYEXTRA_NO; uitlegblad KEYGUIDE_HEAD_EXTRA
- Commando's:     /mh block extras, /mh block extras on|off
- Spel:           Forever

## 24 nov 2026 — "Do this now": knop How you play + vrije tasplekken
- Tag + commit:   v5.9.0 (99770bc)
- Status:         staat op CurseForge
- Mag op de site: nee (niet uit)
- Speler ziet:    Onderaan "Do this now" een knop naar How you play, en links van je goud hoeveel tasplekken je nog vrij
                  hebt (oranje als het bijna vol is, rood als het vol is). *(getest door Rob)*
- Knoplabels:     FOV_TAB_PLAY, FDONOW_BAGS_FREE_FMT
- Commando's:     geen
- Spel:           Forever

## 24 nov 2026 — Forever: uitlegblad "Why these keys?" bij het 12 × 4-blok
- Tag + commit:   v5.9.0 (commit: deze regel)
- Status:         staat op CurseForge
- Mag op de site: nee, nog niet. Rob wil het blad later óók als site-pagina (via de site-chat); de tekst per toets staat
                  in `docs/forever/KEYBLOCK12_TAKEN.md` (gemeten) en in Locales KEYGUIDE_* (7 talen).
- Speler ziet:    In het toetsenblok (Forever, 12 × 4) een knop "Why these keys?": per toets de vaste taak en waarom, zonder
                  spellnamen. Heal = C (groot) en Shift-C (snel).
- Knoplabels:     KEYGUIDE_BTN
- Commando's:     geen nieuwe (via /mh block)
- Spel:           Forever

## 24 nov 2026 — Forever: toetsenblok "12 × 4" (keuze naast het oude blok)
- Tag + commit:   v5.9.0 (commit: deze regel)
- Status:         staat op CurseForge
- Mag op de site: nee, nog niet (geen release; Rob test eerst).
- Speler ziet:    Een tweede indeling van het toetsenblok: dezelfde 12 toetsen (1-4, Q E R F, Z X C V) zonder modifier, met
                  Shift, met Ctrl en met Alt. Per class gekozen; potions, healthstone, bandage en trinket op de Ctrl-balk.
                  Het oude blok blijft de standaard.
- Knoplabels:     KEYBLOCK_BTN_PLACE (ongewijzigd)
- Commando's:     /mh block style old, /mh block style 12x4
- Spel:           Forever

## 24 nov 2026 — Forever: groepsbord met buffs en consumables (zoals Midnight's ready check)
- Tag + commit:   v5.9.0 (commit: deze regel)
- Status:         staat op CurseForge
- Mag op de site: nee, nog niet (geen release; Rob test eerst).
- Speler ziet:    Bij een ready check (of met /mh readyboard) een bord met een rij per groepslid: jouw elixer/flask, eten,
                  wapen, potions en healthstone, en van iedereen de class-buffs (wie mist hem, wie kan hem geven). Je eigen
                  buff klik je aan om hem te casten. Andermans tassen ziet MH niet.
- Knoplabels:     FCONS_TITLE
- Commando's:     /mh readyboard, /mh readyboard auto on|off (/mh readycheck is voor ons)
- Spel:           Forever

## 24 nov 2026 — Forever: Warrior toets 3 en Priest-gids (na Blizzards hotfix van 23 nov)
- Tag + commit:   v5.9.0 (a84ac30)
- Status:         staat op CurseForge
- Mag op de site: nee, nog niet (geen release).
- Speler ziet:    Toets 3 van een Warrior zonder het talent Mortal Strike doet weer Bloodthirst of Shield Slam. De Priest-gids
                  zegt niet meer dat Chastise niet werkt in Shadowform.
- Knoplabels:     geen nieuwe
- Commando's:     geen nieuwe
- Spel:           Forever

## 23 nov 2026 — Forever: layer-meting (alleen voor ons) + teller in het class-questkaartje
- Tag + commit:   v5.9.0 (commit: deze regel)
- Status:         staat op CurseForge
- Mag op de site: nee, nog niet (geen release; Rob test eerst).
- Speler ziet:    Het class-questkaartje toont hoeveel je al hebt ("Vile Familiar Head: 4/6"). De layer-meting ziet niemand.
- Knoplabels:     geen nieuwe
- Commando's:     /mh layer is voor ons (niet op de site)
- Spel:           Forever

## 23 nov 2026 — Forever: upgrade aantrekken vanuit "Do this now"
- Tag + commit:   v5.9.0 (commit: deze regel)
- Status:         staat op CurseForge
- Mag op de site: nee, nog niet (geen release; Rob test eerst).
- Speler ziet:    Elk stuk uitrusting in je tas dat beter is dan wat je draagt, krijgt een groene regel bovenaan "Do this
                  now": "Upgrade: [item] · vak · wat beter is" met [Wear it] en [Not this one]. Niet in gevecht.
- Knoplabels:     FWEAR_BTN, FWEAR_SKIP, SET_FOREVER_WEAR_TITLE
- Commando's:     /mh wear reset (overgeslagen items terug); /mh wear why is voor ons
- Spel:           Forever

## 23 nov 2026 — Forever: MH leest QuestieDB als je het hebt
- Tag + commit:   v5.9.0 (commit: deze regel)
- Status:         staat op CurseForge
- Mag op de site: nee, nog niet (geen release; Rob test eerst).
- Speler ziet:    Met de addon QuestieDB aan: "Ready to turn in" met een knop die de pijl naar de NPC zet, en plekken
                  voor dungeon-questgevers waar MH er zelf geen had. Die regels zeggen "(QuestieDB)". MH levert niets van
                  QuestieDB mee. Gebruik de naam/het logo van Questie niet; wel "Uses QuestieDB if you have it installed".
- Knoplabels:     FQDB_BTN_TURNIN, SET_FOREVER_QDB_TITLE
- Commando's:     geen voor spelers (/mh questiedb is voor ons)
- Spel:           Forever

## 23 nov 2026 — Forever: meting QuestieDB (alleen voor ons)
- Tag + commit:   v5.9.0 (commit: deze regel)
- Status:         staat op CurseForge
- Mag op de site: nee. `/mh questiedb` is een meetknop voor ons, geen spelersfunctie.
- Speler ziet:    niets.
- Knoplabels:     geen
- Commando's:     /mh questiedb, /mh questiedb here (niet op de site)
- Spel:           Forever

## 22 nov 2026 — release 5.8.0 (staat op CurseForge)
- Tag + commit:   v5.8.0 / 899a225. Release-run GitHub 45073286641: geslaagd; log: CurseForge, Wago en GitHub
                  voor beide zips. CurseForge-API (GEMETEN): 9761148 `MidnightHelper-v5.8.0.zip` (12.0.7-12.1.7)
                  en 9761167 `MidnightHelper-v5.8.0-forever.zip` (1.60.1), beide releaseType 1, status 4.
- Status:         staat op CurseForge
- Mag op de site: ja. Robs go, letterlijk: *"crates zwijgen en go voor 5.8.0"*
                  Waylaid Crates en de mage Study-tip niet noemen.
- Speler ziet:    de tekst in `RELEASE_NOTES.md` (= `docs/CURSEFORGE_5.8.0.md`).
- Vervalt:        bij de release is de Platynator-pagina (Midnight, tab Addons) weg: haal haar dan van de site als ze
                  daar genoemd wordt.
- Naamsvermelding: staat in de releasetekst en in CURSEFORGE_DESCRIPTION.md (door Rob geplakt, 22 nov:
                  "aan mijn kant alles gedaan"; live pagina niet door ons gezien) (Polestar, AllTheThings, Spoken / Efficient
                  Games). Bij de release ook op de site.
- Knoplabels:     geen
- Commando's:     geen
- Spel:           Forever + Midnight (alleen Platynator-pagina weg)

## 22 nov 2026 — Forever: class quest als kaartje, ook het briefje van level 1
- Tag + commit:   v5.8.0 (commit: zie git log, "class quest card")
- Status:         staat op CurseForge
- Mag op de site: ja (staat in de releasetekst van 5.8.0; Robs go staat in het releaseblok)
- Speler ziet:    *(getest door Rob op een Tauren hunter)* een opvallend kaartje met je class-queststap (quest, bij wie, waar), nu ook het briefje dat een nieuw
                  character naar de trainer stuurt, voor alle 56 combinaties van class en ras. Heb je HandyNotes: Class
                  Trainers, dan gebruikt de pijl bij class quests de plek uit die addon.
- Knoplabels:     FCQ_BTN, FCQWIN_SW
- Commando's:     /mh classquest
- Spel:           Forever

## 22 nov 2026 — Forever: meer vensters dicht in de stijl van het overzicht
- Tag + commit:   v5.8.0 (commit: zie git log, "windows in style A")
- Status:         staat op CurseForge
- Mag op de site: ja (staat in de releasetekst van 5.8.0; Robs go staat in het releaseblok)
- Speler ziet:    Bags full, Durability en How to play zijn dicht, in de stijl van het overzicht *(getest door Rob)*. (Zeven oude
                  reservevensters ook, die opent een speler niet meer: niet noemen.)
- Knoplabels:     geen
- Commando's:     /mh bagfull show, /mh play
- Spel:           Forever

## 22 nov 2026 — Forever: Skill up-venster leesbaar, knop noemt het beroep
- Tag + commit:   v5.8.0 (commit: zie git log, "Skill up window")
- Status:         staat op CurseForge
- Mag op de site: ja (staat in de releasetekst van 5.8.0; Robs go staat in het releaseblok)
- Speler ziet:    het Skill up-venster is dicht (stijl van het overzicht), zegt erbij als MH nog niet weet welke trainer of
                  verkoper, en de knop onderin noemt het beroep.
- Knoplabels:     FSKILL_GO_TRAINER_FMT (het label van 5.7.0 was FSKILL_GO_TRAINER)
- Commando's:     /mh skillup
- Spel:           Forever

## 22 nov 2026 — Forever: waar haal ik dit recept?
- Tag + commit:   v5.8.0 (commit: zie git log, "where you get a recipe")
- Status:         staat op CurseForge
- Mag op de site: ja (staat in de releasetekst van 5.8.0; Robs go staat in het releaseblok)
- Speler ziet:    bij een recept dat je nog niet kent: waar je het haalt (trainer, verkoper, monsters, quest), wat je
                  ervoor nodig hebt, en bij 206 recepten een pijl. Waar het oude kennis kan zijn staat "Classic data, not
                  yet seen in Forever". 1102 van de 2119 recepten.
- Naamsvermelding: VERPLICHT bij de release, zichtbaar op drie plekken: RELEASE_NOTES.md, CURSEFORGE_DESCRIPTION.md
                  (credits) en de site bij deze functie: "Includes data from Polestar Recorder sessions by the Polestar
                  authors (github.com/fitzforge/polestar), CC BY 4.0, filtered and reduced." Staat al in het databestand.
- Knoplabels:     FSRC_GO_FMT
- Commando's:     /mh skillup, /mh skillup probe
- Spel:           Forever

## 22 nov 2026 — Forever: bekende recepten kloppen per character
- Tag + commit:   v5.8.0 (commit: zie git log, "known recipes")
- Status:         staat op CurseForge
- Mag op de site: ja (staat in de releasetekst van 5.8.0; Robs go staat in het releaseblok)
- Speler ziet:    Skill up onthoudt per character alleen de recepten uit je eigen beroepenvenster; het beroep van iemand
                  anders (een link) telt niet mee. *(getest door Rob: eigen beroepen op één character; niet de link)*
- Knoplabels:     geen
- Commando's:     /mh skillup probe
- Spel:           Forever

## 22 nov 2026 — Forever: Bags full helpt al bij bijna vol
- Tag + commit:   v5.8.0 (commit: zie git log, "almost full")
- Status:         staat op CurseForge
- Mag op de site: ja (staat in de releasetekst van 5.8.0; Robs go staat in het releaseblok)
- Speler ziet:    Bags full opent al bij bijna vol (standaard 2 plekken vrij), met schakelaar. Grijze dingen zonder
                  verkoopwaarde kunnen ook weg; Destroy vraagt altijd eerst.
- Knoplabels:     FBAG_EARLY_SW, FBAG_TITLE_NEAR
- Commando's:     /mh bagfull, /mh bags
- Spel:           Forever

## 22 nov 2026 — Forever: Bags full, eerst je reservetas
- Tag + commit:   v5.8.0 (commit: zie git log, "spare bag")
- Status:         staat op CurseForge
- Mag op de site: ja (staat in de releasetekst van 5.8.0; Robs go staat in het releaseblok)
- Speler ziet:    heb je een leeg tasvakje en een losse gewone tas, dan biedt Bags full eerst aan die aan te trekken
                  (één klik, er gaat niets weg).
- Knoplabels:     geen eigen sleutel (de knop toont het woord van het spel, Engels: Equip)
- Commando's:     /mh bagfull
- Spel:           Forever

## 22 nov 2026 — Forever: Bags full beschermt je voorraad
- Tag + commit:   v5.8.0 (commit: zie git log, "never suggest food")
- Status:         staat op CurseForge
- Mag op de site: ja (staat in de releasetekst van 5.8.0; Robs go staat in het releaseblok)
- Speler ziet:    Bags full stelt eten, drinken, munitie, class-reagentia en quest-items nooit meer voor als weggooien, en
                  ook geen gif, drankjes, elixers, flasks, verband, scrolls, sleutels, tassen, recepten of leerboeken,
                  en geen huisdieren, rijdieren of andere dingen waar je iets van leert.
                  In 5.7.0 kan dat bij eten, drinken, munitie en class-reagentia nog wel.
                  *(getest door Rob: niets wat hij wil houden in de lijst; niet per soort)*
- Knoplabels:     geen
- Commando's:     /mh bagfull
- Spel:           Forever

## 22 nov 2026 — Forever: waar haal ik dit ingrediënt?
- Tag + commit:   v5.8.0 (commit: zie git log, "where you get a reagent")
- Status:         staat op CurseForge
- Mag op de site: ja (staat in de releasetekst van 5.8.0; Robs go staat in het releaseblok)
- Speler ziet:    bij 194 ingrediënten in de tooltip en in Skill up: dat het van monsters valt (geen plek), met welk beroep je het verzamelt (Herbalism, Mining, Skinning)
                  of wie het verkoopt. Skill up heeft een knop met de pijl naar die verkoper. Bron: AllTheThings (MIT) +
                  Wowhead + Zygor (alleen nummers) + de client + Polestar-opnames (CC BY 4.0).
- Naamsvermelding: VERPLICHT bij de release, zelfde drie plekken en tekst als bij "waar haal ik dit recept?".
- Knoplabels:     FSRC_GO_FMT
- Commando's:     /mh usedfor [on|off], /mh skillup
- Spel:           Forever

## 22 nov 2026 — Forever: talentpunt valt op in Do this now, zonder knop
- Tag + commit:   v5.8.0 (commit: zie git log, "talent window")
- Status:         staat op CurseForge
- Mag op de site: ja (staat in de releasetekst van 5.8.0; Robs go staat in het releaseblok)
- Speler ziet:    met een vrij talentpunt staat die regel bovenaan in Do this now, in goud met een ster, en noemt de toets
                  waarmee je zelf Talents opent. MH opent dat venster niet meer (dat kon "action blocked" geven).
- Knoplabels:     geen
- Commando's:     geen nieuwe
- Spel:           Forever

## 22 nov 2026 — Forever: /mh rest off|on|test gerepareerd
- Tag + commit:   v5.8.0 (commit: zie git log, "Forever XP per hour")
- Status:         staat op CurseForge
- Mag op de site: ja (staat in de releasetekst van 5.8.0; Robs go staat in het releaseblok)
- Speler ziet:    /mh rest off zet de waarschuwing voor weinig mana of health weer uit; /mh rest on zet hem terug.
- Knoplabels:     geen nieuwe
- Commando's:     /mh rest on|off|test|mana <n>|health <n>
- Spel:           Forever

## 21 nov 2026 — Forever: XP per uur en tijd tot je volgende level
- Tag + commit:   v5.8.0 (commit: zie git log, "Forever XP per hour")
- Status:         staat op CurseForge
- Mag op de site: ja (staat in de releasetekst van 5.8.0; Robs go staat in het releaseblok)
- Speler ziet:    Onder de XP-balk van het Forever-overzicht: "level N in X h Y min", in het tempo van je laatste uur
                  spelen; de tooltip geeft je XP per uur. Alleen ingelogde tijd telt. Schakelaar in Quiet helpers.
- Knoplabels:     FXPRATE_SW
- Commando's:     /mh rest xp
- Spel:           Forever

## 21 nov 2026 — Forever: dungeon-quests per dungeon (22 nov terug op main)
- Tag + commit:   v5.8.0 (commit: zie git log, "dungeon quests back")
- Status:         staat op CurseForge
- Mag op de site: ja (staat in de releasetekst van 5.8.0; Robs go staat in het releaseblok)
- Speler ziet:    In het overzicht, tab Dungeons, heeft een dungeon met quests een knop "Quests N": een venster met de
                  quests die je eerst ophaalt (questgever + zone, knop "Way ›" zet de pijl), wat al in je log staat, wat je
                  in de dungeon krijgt, wat later in een reeks komt, en hoeveel je al gedaan hebt. 32 dungeons; nummers en
                  plekken uit Zygor.
- Knoplabels:     FDQ_BTN_FMT, FDQ_TITLE_FMT, FOV_GO_SHORT
- Commando's:     /mh dungeons quests [key], /mh dungeons quests check [key]
- Spel:           Forever

## 21 nov 2026 — release 5.7.0 (staat op CurseForge)
- Tag + commit:   v5.7.0 / e215cc8. Release-run GitHub 44915363010: geslaagd (3m34s); log: CurseForge, Wago en GitHub
                  "Success!" voor beide zips. CurseForge-API (GEMETEN, na Robs "Beide zijn approved"): 9734057
                  `MidnightHelper-v5.7.0.zip` (12.0.7-12.1.7) en 9734079 `MidnightHelper-v5.7.0-forever.zip` (1.60.1),
                  beide releaseType 1, status 4.
- Status:         staat op CurseForge
- Mag op de site: ja. Rob, letterlijk: *"reload gedaan, tekst staat goed, go voor 5.7.0"* en in de bouwchat: *"Beide zijn
                  approved en ik zal in de sidechat de go geven."* (de go voor de site geeft Rob zelf in de site-chat). Wat de site als "nieuw" noemt = de releasetekst: Waylaid Crates en de mage Study-tip zitten
                  wel in de zip, maar staan NIET in de tekst (nog niet door Rob getest) → nog niet op de site.
- Speler ziet:    zie `RELEASE_NOTES.md` (= `docs/CURSEFORGE_5.7.0.md`): nieuw Forever-overzicht (tabs rechts), Which
                  city?, volgend talentpunt in Do this now (Paladin), level-en-tank-plan + Dual Spec, Smart Buff (Mage,
                  Priest, Druid), Skill up, Bags full (Destroy), Repair & sell, worn gear, Rested XP, quest-glinster,
                  erts en kruiden, slimme zegen op muis/doelwit, eigen instellingen per character, zeppelinplatform;
                  beide spellen: buff-bedankje; Midnight: renown-regel.
                  *(getest door Rob: Which city?, Skill up, Bags full + Destroy, charkey, erts/kruiden rood bij te lage
                  skill, Comprehend-melding weg, zoek-sprong, ondertitel)*
- Knoplabels:     FTALENT_SW, FSBUFF_SW, FOV_LAYOUT_SW, FOV_FIND_MODE_CITY, FBAG_DESTROY, FDUR_SW, FREST_SW, FNODE_GLOW_SW
- Commando's:     /mh, /mh skillup
- Spel:           vooral Forever; beide: buff-bedankje; Midnight: renown-regel

## 21 nov 2026 — Forever: volgend talentpunt in Do this now
- Tag + commit:   v5.7.0 (commit: zie git log, "next talent")
- Status:         staat op CurseForge
- Mag op de site: ja (staat in de releasetekst van 5.7.0; Robs go staat in dat blok)
- Speler ziet:    met een vrij talentpunt zegt Do this now in welk talent het moet, met de tooltip; MH leest je talenten
                  en slaat over wat je al hebt. Nu voor Paladins (Retribution en Protection), andere classes volgen.
- Knoplabels:     `FTALENT_SW`, `FTALENT_BTN`
- Commando's:     `/mh talent`
- Spel:           Forever

## 21 nov 2026 — Forever: Smart Buff (Mage, Priest, Druid)
- Tag + commit:   v5.7.0 (commit: zie git log, "Smart Buff")
- Status:         staat op CurseForge
- Mag op de site: ja (staat in de releasetekst van 5.7.0; Robs go staat in dat blok)
- Speler ziet:    macro "MH Smart Buff" zet Arcane Intellect / Power Word: Fortitude / Mark of the Wild op de speler onder
                  je muis, anders op je doelwit. Standaard uit. *(getest door Rob: mage)*
- Knoplabels:     `FSBUFF_SW`
- Commando's:     `/mh smartbuff [on|off]`
- Spel:           Forever

## 21 nov 2026 — Forever: level en tank, respec en Dual Spec, Wolfsbane
- Tag + commit:   v5.7.0 (commit: zie git log, "level and tank plans")
- Status:         staat op CurseForge
- Mag op de site: ja (staat in de releasetekst van 5.7.0; Robs go staat in dat blok)
- Speler ziet:    How you play begint met een plan om te levelen en tanken (Paladin, Warrior, Druid) en legt voor elke
                  class talenten resetten en Dual Spec uit; Undead Paladins horen eerst Two-Handed Swords te leren voor
                  Wolfsbane. Tankstats Paladin: Stamina, dan Intellect.
- Knoplabels:     `FDONOW_WOLFSBANE_FMT`, `FDONOW_DUALSPEC`
- Commando's:     —
- Spel:           Forever

## 21 nov 2026 — Forever: zoeken springt naar de schakelaar + "for WoW Forever"
- Tag + commit:   v5.7.0 (commit edb8bc3)
- Status:         staat op CurseForge
- Mag op de site: ja (staat in de releasetekst van 5.7.0; Robs go staat in dat blok) *(getest door Rob)*
- Speler ziet:    klik op een schakelaar in de zoekresultaten: Quiet helpers gaat open en die schakelaar licht op.
                  Onder de naam van het overzicht staat "for WoW Forever".
- Knoplabels:     geen (het regeltje "for WoW Forever" is op 2 jan 2027 weggehaald, zie dat blok; in 6.3.0 staat het er nog)
- Commando's:     —
- Spel:           Forever

## 21 nov 2026 — Forever: Waylaid Crates
- Tag + commit:   v5.7.0 (commit: zie git log, "Forever: Waylaid Crates")
- Status:         staat op CurseForge
- Mag op de site: nee (in bouw, niet getest)
                  Mag op de site: na Robs test (16 dec). Rob via Sparring 16-12, letterlijk: *"ik volg je advies"*
                  (advies: nu testen, goed = de site-chat mag het op de site zetten). De mage Study-tip (eigen kop
                  hier ontbreekt; zie 5.7.0 hierboven) hoort bij dezelfde test. Test: TESTLIJST "16 dec (Forever:
                  Waylaid Crates en mage Study …)".
- Speler ziet:    in de tooltip van een krat elke bundel die erin mag en hoeveel je hebt (tassen + bank); een verzegelde
                  krat of Shipping Label zegt bij wie je inlevert (Marcy Baker / Dokimi); komt er een in je tas, dan een
                  klein venster met Show the way. In Find -> In town: "Deliver crates", met je Merchant's Favor en rang.
- Knoplabels:     `FCITY_CAT_CRATES`, `FCRATE_SW`, `FVEND_TIP_WAY`
- Commando's:     `/mh crates [test|on|off]`
- Spel:           Forever

## 20 nov 2026 — Forever: Repair & sell
- Tag + commit:   v5.7.0 (commit: zie git log, "Forever: Repair & sell")
- Status:         staat op CurseForge
- Mag op de site: ja (staat in de releasetekst van 5.7.0; Robs go staat in dat blok)
- Speler ziet:    in Find (In town en Which city?) de verkopers die repareren, dichtstbijzijnde eerst, met Show the way;
                  in het Tas vol-venster de dichtstbijzijnde met een knop. MH leert bij elk verkoopvenster wie repareert.
                  Plus: zakt je meest versleten item onder 25%, dan een klein venster met dezelfde knop (schakelaar
                  `FDUR_SW`, standaard aan; `/mh durability [test]`).
- Knoplabels:     `FCITY_CAT_REPAIR`
- Commando's:     geen nieuwe (`/mh vendor check` telt ze)
- Spel:           Forever

## 20 nov 2026 — Midnight: Renown in het alt-overzicht
- Tag + commit:   v5.7.0 (commit: zie git log, "Midnight: Renown in het alt-overzicht")
- Status:         staat op CurseForge
- Mag op de site: ja (staat in de releasetekst van 5.7.0; Robs go staat in dat blok)
- Speler ziet:    bovenaan het alt-overzicht één regel met je renown voor de hele account (elke Midnight-factie en je
                  rang), met een tooltip per factie.
- Knoplabels:     geen (regel `ALT_RENOWN_LINE_FMT`)
- Commando's:     geen nieuwe
- Spel:           Midnight

## 20 nov 2026 — Forever: Tas vol (stap 1)
- Tag + commit:   v5.7.0 (commit: zie git log, "Forever: Tas vol stap 1")
- Status:         staat op CurseForge
- Mag op de site: ja (staat in de releasetekst van 5.7.0; Robs go staat in dat blok)
- Speler ziet:    als je tas vol is (iets past niet), een venstertje met de drie goedkoopste dingen in je tas en waarom
                  ze weg kunnen, plus of de loot meer waard is. MH gooit zelf niets weg.
- Knoplabels:     `FBAG_TITLE`
- Commando's:     /mh bagfull [show | test | on | off]
- Spel:           Forever

## 20 nov 2026 — Forever: Skill up voor je beroepen
- Tag + commit:   v5.7.0 (commit: zie git log, "Forever: Skill up")
- Status:         staat op CurseForge
- Mag op de site: ja (staat in de releasetekst van 5.7.0; Robs go staat in dat blok)
- Speler ziet:    per maakberoep wat je nu maakt voor een skillpunt ("make about 10x …"), de drie zekerste recepten met
                  kleur en geschatte kans, wat je ervoor nodig hebt (tas + bank) en de weg naar je trainer. In tooltips
                  de kleurgrenzen van een recept en je kans. Geen geldbedragen.
- Knoplabels:     `FSKILL_BTN`, `FSKILL_GO_TRAINER`
- Commando's:     /mh skillup [probe | on | off]
- Spel:           Forever

## 20 nov 2026 — Forever: Find "Which city?", stap 3 van 4
- Tag + commit:   v5.7.0 (commit: zie git log, "Forever: Find stap 3")
- Status:         staat op CurseForge
- Mag op de site: ja (staat in de releasetekst van 5.7.0; Robs go staat in dat blok)
- Speler ziet:    in Find twee knoppen: "What am I looking for?" (de oude lijst) en "Which city?": kies een stad en zie
                  daar de herberg, bank, veilinghuis, brievenbus, flight master, boten/zeppelins en je class trainer,
                  plus hoe je er komt en "Route to <stad>". Met een zoekveld.
- Knoplabels:     `FOV_FIND_MODE_WHAT`, `FOV_FIND_MODE_CITY`, `FOV_FIND_CITY_ROUTE_FMT`, `FOV_FIND_SEARCH`
- Commando's:     geen nieuwe
- Spel:           Forever

## 20 nov 2026 — Forever: nieuw overzicht (tabbladen rechts), stap 1 van 4
- Tag + commit:   v5.7.0 (commit: zie git log, "Forever: nieuw overzicht stap 1")
- Status:         staat op CurseForge
- Mag op de site: ja (staat in de releasetekst van 5.7.0; Robs go staat in dat blok)
- Speler ziet:    een groter Forever-overzicht met de tabbladen als hoge knoppen rechts; de oude indeling blijft te
                  kiezen in Quiet helpers.
- Knoplabels:     `FOV_LAYOUT_SW`
- Commando's:     geen nieuwe
- Spel:           Forever

## 20 nov 2026 — Forever: Hearthstone en teleports in de route
- Tag + commit:   v5.7.0 (commit: zie git log, "Forever: teleports in de route")
- Status:         staat op CurseForge
- Mag op de site: ja (staat in de releasetekst van 5.7.0; Robs go staat in dat blok)
- Speler ziet:    de route-pijl stelt je Hearthstone of je class-teleport voor als dat sneller is, en zegt ongeveer
                  hoe lang de reis duurt.
- Knoplabels:     geen nieuwe
- Commando's:     /mh travel
- Spel:           Forever

## 20 nov 2026 — Forever: rested XP, uitloggen op de goede plek
- Tag + commit:   v5.7.0 (commit: zie git log, "Forever: Rest XP")
- Status:         staat op CurseForge
- Mag op de site: ja (staat in de releasetekst van 5.7.0; Robs go staat in dat blok)
- Speler ziet:    log je uit buiten een herberg of stad, dan toont MH de dichtstbijzijnde plek om uit te rusten
                  (met een pijl) en zegt of je Hearthstone klaar is. Ook een regel in de XP-tooltip van het overzicht.
- Knoplabels:     `FREST_SW`, `FCQ_BTN`
- Commando's:     /mh rest [go]
- Spel:           Forever

## 20 nov 2026 — Forever: erts en kruiden (icoon van de game + gloed van MH)
- Tag + commit:   v5.7.0 (commit: zie git log, "Forever: erts en kruiden")
- Status:         staat op CurseForge
- Mag op de site: ja (staat in de releasetekst van 5.7.0; Robs go staat in dat blok)
- Speler ziet:    twee schakelaars in Quiet helpers. 1: de game toont een houweel of kruidje boven de dichtstbijzijnde
                  ertsader of het kruid (tot ~15 m, één tegelijk). 2: MH tekent er een gloed op (goud = erts, groen =
                  kruid, grijs = nog niet te verzamelen). Standaard uit; uitzetten zet je oude instellingen terug.
- Knoplabels:     `FNODE_ICON_SW`, `FNODE_GLOW_SW`
- Commando's:     /mh sparkle icon on|off, /mh sparkle glow on|off
- Spel:           Forever

## 20 nov 2026 — Forever: questitems glinsteren in plaats van een rand
- Tag + commit:   v5.7.0 (commit: zie git log, "Forever: Loot Sparkles")
- Status:         staat op CurseForge
- Mag op de site: ja (staat in de releasetekst van 5.7.0; Robs go staat in dat blok)
- Speler ziet:    een schakelaar in Quiet helpers: questitems die je kunt looten glinsteren weer, in plaats van een
                  rand. Standaard uit; uitzetten zet je oude grafische instellingen terug.
- Knoplabels:     `FLS_SW`
- Commando's:     /mh sparkle [on|off]
- Spel:           Forever

## 19 nov 2026 — release 5.6.0 (staat op CurseForge)
- Tag + commit:   v5.6.0 / cf06c1e. Release-run GitHub 44520447351: geslaagd; log: CurseForge, Wago en GitHub
                  "Success!" voor beide zips. CurseForge-API (GEMETEN): 9699302 `MidnightHelper-v5.6.0.zip`
                  (12.0.7-12.1.7) en 9699316 `MidnightHelper-v5.6.0-forever.zip` (1.60.1), beide releaseType 1, status 4.
- Status:         staat op CurseForge
- Mag op de site: ja. Rob via sparring, letterlijk: *"Go voor release."* Zijn
                  Midnight-check: *"Ik krijg geen fouten in WoW Midnight."* CURSEFORGE_DESCRIPTION.md bijgewerkt
                  (Rob plakt die zelf).
- Afspraak:       🔴 bij DEZE release zet de site-chat de **screenshots-draft v2** live (afspraak van 18 nov, hieronder).
- Speler ziet:    zie `RELEASE_NOTES.md` (= `docs/CURSEFORGE_5.6.0.md`): bazengids 28 dungeons (met 3D-model en klein
                  baaskaartje), zoekbalk, Travel, rares (je eigen gebied eerst), de juiste class trainer, tooltips overal
                  (lichtblauwe namen), "You just learned", wapenquests, buff "runs out soon", je goud in Do this now,
                  Comprehension (mage), slimme zegen-knop (paladin), "Used for" noemt het recept (ook Midnight).
                  *(getest door Rob: trainer-pijl, Comprehension-rij, Recipes-regel, rares, blauwe namen + goud,
                  "You just learned", loot-tooltips, baasmodel, lange namen)*
- Knoplabels:     FDG_BTN, FDG_CARD_SW, FRANK_LIST_SW, FBLESS_BTN_SW, FOV_SUB_QUIET, FOV_TAB_KEYS
- Commando's:     /mh, /mh bosses, /mh trainer go
- Spel:           vooral Forever; Midnight: "Used for"-recepten, tooltip op de reisknop, twee reparaties

## 18 nov 2026 — concept voor de volgende release klaargezet (nog GEEN release)
- Tag + commit:   geen tag; concept in `docs/CURSEFORGE_DRAFT_volgende.md` (geen versienummer, geen RELEASE_NOTES.md)
- Status:         staat op CurseForge (uit in 5.6.0, getagd 19 nov; rechtgezet 2 dec)
- Mag op de site: nee, nog niet. Rob beslist zelf of en wanneer de release komt (via sparring: "Fable mag en ik volg je
                  advies"; advies: concept klaarzetten).
- Afspraak:       🔴 bij DIE release zet de site-chat de **screenshots-draft v2** live (samen met de nieuwe tekst).
- Speler ziet:    zie het concept: bazengids 28 dungeons, zoekbalk, Travel, rares, class-quest-voorwaarden,
                  disenchant, Open-box button, ranks kiezen, Reputation & currency.
- Spel:           vooral Forever; twee Midnight-reparaties

## 18 nov 2026 — Forever: bazengids (stap 1 + 2a + 2b, alle 28 dungeons)
- Tag + commit:   geen tag (2a = 87f3488; 2b = de commit die deze regel bijwerkt)
- Status:         staat op CurseForge (uit in 5.6.0, getagd 19 nov; rechtgezet 2 dec)
- Mag op de site: nee (nog niet uit; Rob heeft het nog niet in het spel gezien)
- Speler ziet:    WoW Forever heeft geen Dungeon Journal. MH toont per dungeon wie de bazen zijn, wat ze doen, één tip
                  en 2-3 items die het weten waard zijn — nu alle 28 dungeons tot level 60, in 7 talen; bazennamen zoals
                  boven hun hoofd. Nieuwe
                  Forever-dungeons zeggen zelf dat de regels later nog eens nagekeken worden.
- Knoplabels:     FDG_BTN (knop "Bosses" op een dungeonregel in het overzicht), FDG_TITLE (venstertitel)
- Commando's:     /mh bosses, /mh bosses check
- Spel:           Forever

## 17 nov 2026 — release 5.5.0 (staat op CurseForge)
- Tag + commit:   v5.5.0 / 41f8ec3. Release-run GitHub 44137237357: geslaagd; log: CurseForge, Wago en GitHub
                  "Success!" voor beide zips. CurseForge-API (GEMETEN): 9669670 `MidnightHelper-v5.5.0.zip`
                  (12.0.7-12.1.7) en 9669685 `MidnightHelper-v5.5.0-forever.zip` (1.60.1), beide releaseType 1, status 4.
- Status:         staat op CurseForge (Rob via sparring, letterlijk: "Go voor 5.5.0 (en dit is binnen een uur 🙂 )")
- Mag op de site: ja. CURSEFORGE_DESCRIPTION.md bijgewerkt (Forever-overzicht, Find, class quests); Rob plakt die zelf
                  op CurseForge.
- Bundelt:        de regels hieronder van na v5.4.0 → ook die staan nu op CurseForge (v5.5.0).
- Speler ziet:    alles in `RELEASE_NOTES.md` (= `docs/CURSEFORGE_5.5.0.md`). Bundelt de regels hieronder van na v5.4.0:
                  16 nov druid class-quests + rollen; 17 nov Warlock, Warrior, Hunter en Rogue, Shaman, Priest, Paladin
                  en Mage class-quests; How to play per rol; opzij voor de Forever Leveling Guide; kamperen stap 1;
                  Legacy Points stap 1. Plus wat hier nog GEEN eigen regel had: het overzicht `/mh overview` als
                  voordeur (7 tabs Now · Your class · Find · Professions · Dungeons & group · Keys & macros ·
                  Characters; tandwiel Quiet helpers · Tools · All commands; oude venster + Dock-knop weg in Forever;
                  losse vensters in dezelfde stijl), Find "In town" (bank, veilinghuis, brievenbus, herberg, neutrale
                  AH's gemarkeerd), tien handige macro's met je hoogste rang, Free key, zegen-tip voor paladins, Hall of
                  Thanes voor Horde. Grotendeels *(niet in het spel getest)*.
- Knoplabels:     FOV_TAB_NOW, FOV_TAB_CLASS, FOV_TAB_FIND, FOV_TAB_PROFS, FOV_TAB_DUNG, FOV_TAB_KEYS, FOV_TAB_CHARS,
                  FOV_SUB_QUIET, FOV_SUB_TOOLS, CMDLIST_TITLE, FOV_FIND_SEC_CITY, FCITY_NEUTRAL_TAG, FMAC_EAT_TITLE,
                  FMAC_BTN_FREE, FMAC_BTN_UNDO_KEYS, SET_BLESSTIP_TITLE
- Commando's:     /mh overview (ook /mh, Alt+M, minimapknop), /mh blesstip on|off
- Spel:           Forever (Midnight onveranderd)

## 17 nov 2026 — Forever: Legacy Points, stap 1 ("je hebt N ongebruikte punten")
- Tag + commit:   geen tag / (deze commit, zie git log "Legacy step 1")
- Status:         staat op CurseForge (v5.5.0)
- Mag op de site: ja (uit in 5.5.0)
- Speler ziet:    Heb je ongebruikte Legacy Points, dan zegt "Do this now" hoeveel en waar je ze uitgeeft (namen in
                  jouw taal, uit het spel). /mh legacy laat zien wat MH kan lezen. *(niet in het spel getest)*
- Knoplabels:     FLEGACY_UNUSED_FMT (regel, geen knop)
- Commando's:     /mh legacy
- Spel:           Forever

## 17 nov 2026 — Forever: kamperen, stap 1 ("ga bij het vuur zitten")
- Tag + commit:   geen tag / (deze commit, zie git log "camping step 1")
- Status:         staat op CurseForge (v5.5.0)
- Mag op de site: ja (uit in 5.5.0)
- Speler ziet:    Sta je bij een kampvuur zonder kampbuff, dan zegt "Do this now": ga zitten, na 1 minuut krijg je
                  1 uur Camp Benefits (namen in jouw taal, uit het spel). /mh camp laat zien wat MH kan lezen.
                  *(niet in het spel getest)*
- Knoplabels:     FCAMP_SIT_FMT (regel, geen knop)
- Commando's:     /mh camp
- Spel:           Forever

## 17 nov 2026 — Forever: MH gaat opzij voor de Forever Leveling Guide (schakelaar)
- Tag + commit:   geen tag / (deze commit, zie git log "Forever Leveling Guide")
- Status:         staat op CurseForge (v5.5.0)
- Mag op de site: ja (uit in 5.5.0)
- Speler ziet:    Heeft de Forever Leveling Guide een reisroute, dan zet MH geen eigen speld en tekent geen pijl, en zegt
                  in de chat waarom. Start de gids een route terwijl die van MH loopt, dan stopt MH de zijne en zegt dat.
                  Wie wil dat MH toch stuurt, zet de schakelaar om. *(niet in het spel getest)*
- Knoplabels:     SET_ARROWGUIDE_TITLE ("Step aside for the Forever Leveling Guide")
- Commando's:     /mh arrow guide, /mh arrow
- Spel:           Forever

## 17 nov 2026 — Forever: "How to play" per rol, per 10 levels, voor alle 9 classes
- Tag + commit:   geen tag / 2b2fd6a … b0fbbec (en+nl), 81f4c2b (de/fr/es/esMX/pt/ru)
- Status:         staat op CurseForge (v5.5.0)
- Mag op de site: ja (uit in 5.5.0)
- Speler ziet:    In "How to play" per rol (bv. Protection: tank, Frost: damage from a distance) een simpele volgorde,
                  wat je per 10 levels krijgt (10-60) en 3 beginnersfouten. Alle 9 classes, 7 talen.
                  *(niet in het spel getest)*
- Knoplabels:     FHOWTO_ROLES_SHOW, FHOWTO_ROLES_HIDE
- Commando's:     /mh play
- Spel:           Forever

## 17 nov 2026 — Forever: Mage class-quests stap voor stap (alle 9 classes nu)
- Tag + commit:   geen tag / (deze commit, zie git log "Mage class quests")
- Status:         staat op CurseForge (v5.5.0)
- Mag op de site: ja (uit in 5.5.0)
- Speler ziet:    Mage: "Do this now" leidt je naar je eerste staf of orb (10), Study (6), robe (15) en garment (26),
                  Mage's Wand (30), Celestial Power (35), het Personal Spellbook (42), Magecraft (50), Conjure Water en
                  Polymorph: Pig (60). Daarmee hebben alle negen Forever-classes hun class-quests. *(niet in het spel getest)*
- Knoplabels:     FCQ_BTN ("Show the way"), FCQ_HOWTO_HEAD ("Your class quests")
- Commando's:     /mh classquest, /mh play
- Spel:           Forever

## 17 nov 2026 — Forever: Paladin class-quests stap voor stap
- Tag + commit:   geen tag / (deze commit, zie git log "Paladin class quests")
- Status:         staat op CurseForge (v5.5.0)
- Mag op de site: ja (uit in 5.5.0)
- Speler ziet:    Paladin: "Do this now" leidt je door Redemption (12), Verigan's Fist (20), het paard (40, 60) en
                  Valorfist (50); de nieuwe Undead-paladin krijgt eigen quests (Holy Light, Bandarion Keep, Redemption,
                  Wolfsbane, paard). Begint een quest met een boek in je tas, dan zegt MH dat. *(niet in het spel getest)*
- Knoplabels:     FCQ_BTN ("Show the way"), FCQ_HOWTO_HEAD ("Your class quests")
- Commando's:     /mh classquest, /mh play
- Spel:           Forever

## 17 nov 2026 — Forever: Priest class-quests stap voor stap
- Tag + commit:   geen tag / (deze commit, zie git log "Priest class quests")
- Status:         staat op CurseForge (v5.5.0)
- Mag op de site: ja (uit in 5.5.0)
- Speler ziet:    Priest: "Do this now" stuurt je op level 10 en 20 naar de hogepriester van je ras voor je ras-spell
                  (ook de nieuwe Gnome-priest), plus je eerste gewaad (5) en Ogtinc's quests (50). *(niet in het spel getest)*
- Knoplabels:     FCQ_BTN ("Show the way"), FCQ_HOWTO_HEAD ("Your class quests")
- Commando's:     /mh classquest, /mh play
- Spel:           Forever

## 17 nov 2026 — Forever: Shaman class-quests (totems) stap voor stap
- Tag + commit:   geen tag / (deze commit, zie git log "Shaman class quests")
- Status:         staat op CurseForge (v5.5.0)
- Mag op de site: ja (uit in 5.5.0)
- Speler ziet:    Shaman: "Do this now" leidt je met de pijl naar je Earth- (4), Fire- (10), Water- (20) en Air-totem
                  (30), per ras de goede startplek (ook Dwarf en Skyborne), en bij de Horde Elemental Mastery (52).
                  *(niet in het spel getest)*
- Knoplabels:     FCQ_BTN ("Show the way"), FCQ_HOWTO_HEAD ("Your class quests")
- Commando's:     /mh classquest, /mh play
- Spel:           Forever

## 17 nov 2026 — Forever: Hunter en Rogue class-quests stap voor stap
- Tag + commit:   geen tag / (deze commit, zie git log "Hunter and Rogue class quests")
- Status:         staat op CurseForge (v5.5.0)
- Mag op de site: ja (uit in 5.5.0)
- Speler ziet:    Hunter: "Do this now" leidt je door het temmen van je eerste beesten (10, per ras, ook Human en
                  Skyborne) en The Hunter's Charm (50). Rogue: Blade of Cunning (10), Thieves' Tools (16), Poisons (20),
                  twee nieuwe Forever-opdrachten bij de Dead Drop (23, 30, met "wacht op de brief") en The Azure Key (50).
                  *(niet in het spel getest)*
- Knoplabels:     FCQ_BTN ("Show the way"), FCQ_HOWTO_HEAD ("Your class quests")
- Commando's:     /mh classquest, /mh play
- Spel:           Forever

## 17 nov 2026 — Forever: Warrior class-quests stap voor stap
- Tag + commit:   geen tag / (deze commit, zie git log "Warrior class quests")
- Status:         staat op CurseForge (v5.5.0)
- Mag op de site: ja (uit in 5.5.0)
- Speler ziet:    Warrior: "Do this now" leidt je met de pijl naar Defensive Stance (10, per ras de goede startplek, ook
                  Skyborne), Berserker Stance (30), daarna het Whirlwind-wapen (30) en de Fallen Hero (50). *(niet in het
                  spel getest)*
- Knoplabels:     FCQ_BTN ("Show the way"), FCQ_HOWTO_HEAD ("Your class quests")
- Commando's:     /mh classquest, /mh play
- Spel:           Forever

## 17 nov 2026 — Forever: Warlock class-quests stap voor stap
- Tag + commit:   geen tag / (deze commit, zie git log "Warlock class quests")
- Status:         staat op CurseForge (v5.5.0)
- Mag op de site: ja (uit in 5.5.0)
- Speler ziet:    Warlock: "Do this now" leidt je met de pijl door de quests voor je demonen (Imp, Voidwalker, Succubus en
                  Incubus, Felhunter) en je paarden (Felsteed, Dreadsteed), per ras de goede startplek, NPC-namen in je eigen
                  taal. *(niet in het spel getest)*
- Knoplabels:     FCQ_BTN ("Show the way"), FCQ_HOWTO_HEAD ("Your class quests")
- Commando's:     /mh classquest, /mh play
- Spel:           Forever

## 16 nov 2026 (avond/nacht) — Forever: druid class-quests stap voor stap + druid per rol
- Tag + commit:   geen tag / 4faaaee, 0059fae, 86984a6, bb1635e, dad9c38, 956ed87, f707878 (na de tag v5.4.0)
- Status:         staat op CurseForge (v5.5.0)
- Mag op de site: ja (uit in 5.5.0)
- Speler ziet:    Druid: "Do this now" leidt je stap voor stap door de class-quests (Bear Form, Cure Poison, Aquatic Form,
                  Cat Form, Torwa Pathfinder; Skyborne-druids hun eigen Bear/Cat-ketens), met de pijl en NPC-namen in je
                  eigen taal. How you play heeft bovenaan "Your class quests" en de rol(len) van je richting (beer, kat,
                  Balance, Restoration); de rest achter de knop "All roles". *(niet in het spel getest)*
- Knoplabels:     FHOWTO_ROLES_SHOW / FHOWTO_ROLES_HIDE / FHOWTO_ROLES_FOLD (de knop), FCQ_BTN ("Show the way"),
                  FCQ_HOWTO_HEAD ("Your class quests")
- Commando's:     /mh classquest, /mh play
- Spel:           Forever
- 📌 Ter info: `/mh partytest` (Forever, 53341fa) is een meetknop voor ons, geen spelersfunctie; komt niet op de site.

## 16 nov 2026 — RELEASE 5.4.0 (Midnight + Forever)
- Tag + commit:   v5.4.0 / b23e0ec. Release-run GitHub 43943568777: geslaagd; in het log "Success!" voor CurseForge,
                  Wago en GitHub, beide zips (Retail 19:52:01, Forever 19:53:13 UTC). CurseForge-API (GEMETEN):
                  9653805 `MidnightHelper-v5.4.0.zip` en 9653822 `MidnightHelper-v5.4.0-forever.zip` (1.60.1), beide
                  releaseType 1, status 4 (de Retail-zip verscheen pas later in de openbare files-API).
- Status:         staat op CurseForge (Rob: "beide staan live")
- Mag op de site: Rob via Sparring 16-11, letterlijk: "go"; op de spelerstekst: "laat de bouwchat hem maar aanpassen"
                  (= aanpassen en online zetten). Live zetten op de site: volgens jullie eigen afspraak met Rob.
- Speler ziet:    alles in `RELEASE_NOTES.md` (= `docs/CURSEFORGE_5.4.0.md`); de regels hieronder met "getagd (v5.4.0)".
                  Geen beta.
- Spel:           allebei (twee bestanden: Retail + `-forever`)

## 16 nov 2026 — Forever: "Best stats for you now"
- Tag + commit:   geen tag / (deze commit, zie git log "best stats")
- Status:         staat op CurseForge (v5.4.0)
- Mag op de site: nee (nog niet uit)
- Speler ziet:    "Do this now" zegt welke stats nu het beste zijn voor jouw gekozen richting (en voor Warrior/Paladin/
                  Druid ook als je tankt). De groene tooltipregel volgt dezelfde stats. Niet in het spel gezien.
- Knoplabels:     FDONOW_STATS_FMT, FDONOW_STATS_TANK_FMT
- Commando's:     /mh donow check (bestond al)
- Spel:           Forever

## 16 nov 2026 — Vuurwerk bij een level-up
- Tag + commit:   geen tag / (deze commit, zie git log "fireworks")
- Status:         staat op CurseForge (v5.4.0)
- Mag op de site: nee (nog niet uit)
- Speler ziet:    Bij elk nieuw level een korte bos sterretjes midden in beeld (zonder geluid: het spel geeft zelf al
                  een "ding"). Uit te zetten. Rob zag het werken.
- Knoplabels:     SET_FIREWORKS_TITLE
- Commando's:     /mh fireworks test
- Spel:           allebei

## 16 nov 2026 — Forever: nieuwe spell op geen balk + tooltipregels "nooit voor jouw class" en "nodig voor je quest"
- Tag + commit:   geen tag / (deze commit, zie git log "new spell on no bar")
- Status:         staat op CurseForge (v5.4.0)
- Mag op de site: nee (nog niet uit)
- Speler ziet:    "Do this now" noemt een nieuw geleerde spell die nog op geen balk staat. Op een item zegt de tooltip of
                  jouw class het nooit kan gebruiken, en of het nodig is voor een quest in je log (met de teller).
                  Niet in het spel gezien.
- Knoplabels:     FDONOW_NOBAR_FMT, FITEM_NEVER_FMT, FITEM_QUEST_FMT
- Commando's:     /mh donow check, /mh usedfor (bestonden al)
- Spel:           Forever

## 16 nov 2026 — Midnight: "Je bent 90. Wat nu?"
- Tag + commit:   geen tag / (deze commit, zie git log "max-level")
- Status:         staat op CurseForge (v5.4.0)
- Mag op de site: nee (nog niet uit)
- Speler ziet:    Eén keer, als je character het hoogste level haalt: een klein venster dat wijst naar "My gear: what
                  now?" en Start Here. Niet in het spel gezien.
- Knoplabels:     MAXLVL_POPUP_FMT, MAXLVL_BTN_GEAR, MAXLVL_LATER
- Commando's:     geen voor spelers (/mh maxlevel is een meetknop)
- Spel:           Midnight

## 16 nov 2026 — Forever: buffknop voor steen, olie of poison
- Tag + commit:   geen tag / (deze commit, zie git log "Forever: weapon stones")
- Status:         staat op CurseForge (v5.4.0)
- Mag op de site: nee (nog niet uit)
- Speler ziet:    Heb je een sharpening stone, weightstone, olie of (rogue) poison bij je, past die op je wapen en zit er
                  nog niets op, dan toont de buffknop hem; één klik zet hem erop. Main hand en off hand. Niet in het spel gezien.
- Knoplabels:     MBUFF_TXT_WEAPONITEM_SAY, MBUFF_TXT_WEAPONITEM_OH_SAY, MBUFF_SAY_CLICK_ITEM
- Commando's:     /mh buffs (bestond al)
- Spel:           Forever

## 16 nov 2026 — Forever: opties opgeruimd, upgrade-melding als schakelaar, Self Cast Key-waarschuwing
- Tag + commit:   geen tag / (deze commit, zie git log "Forever: hide the 63 settings")
- Status:         staat op CurseForge (v5.4.0)
- Mag op de site: nee (nog niet uit)
- Speler ziet:    In Forever toont de optiepagina alleen nog wat daar iets doet (63 Midnight-schakelaars weg, o.a. de
                  koppen Dungeon help en Vault). Nieuw onder Gear: een schakelaar voor de melding "upgrade in je tassen".
                  In het macrovenster (Forever én Midnight) een gele regel bij mouseover-macro's met een toets als je
                  Self Cast Key aan staat. Niet in het spel gezien.
- Knoplabels:     SET_PICKUP_TITLE, MACROS_WARN_SELFCAST_FMT
- Commando's:     /mh pickup on|off (bestond al)
- Spel:           Forever (de waarschuwing: allebei)

## 16 nov 2026 — Forever: kaartje "Dungeons in Forever" in de kamer Me
- Tag + commit:   geen tag / 2005da7
- Status:         staat op CurseForge (v5.4.0)
- Mag op de site: nee (nog niet uit)
- Speler ziet:    Een kaartje in de kamer Me dat de dungeonlijst opent. Niet in het spel gezien.
- Knoplabels:     FDUNG_TITLE, TOOLLP_FDUNG_DESC
- Commando's:     /mh dungeons (bestond al)
- Spel:           Forever

## 16 nov 2026 — Schakelaar "Camera verder weg"
- Tag + commit:   geen tag / (deze commit, zie git log "Camera further away")
- Status:         staat op CurseForge (v5.4.0)
- Mag op de site: nee (nog niet uit)
- Speler ziet:    Eén vinkje in de opties: de camera mag verder uitzoomen dan het spel normaal toestaat (Midnight 2.6,
                  Forever 4). Uit = je oude afstand terug. Daarna zelf uitscrollen met het muiswiel. Niet in het spel gezien.
- Knoplabels:     SET_CAMERAFAR_TITLE, SET_CAMERAFAR_DESC
- Commando's:     /mh camera, /mh camera on, /mh camera off
- Spel:           allebei

## 16 nov 2026 — Forever: lijst "Screens" zonder Midnight-schermen
- Tag + commit:   geen tag / (deze commit)
- Status:         staat op CurseForge (v5.4.0)
- Mag op de site: nee (nog niet uit; een reparatie, geen nieuwe functie)
- Speler ziet:    In Forever toont Options → Midnight Helper → Screens alleen de schermen die Forever heeft (eerst ook
                  Midnight-schermen en twee rauwe sleutels). Niet in het spel gezien.
- Knoplabels:     SETTINGS_SCREENS_TITLE
- Commando's:     —
- Spel:           Forever

## 15 nov 2026 — Forever: waarschuwing "geen XP" bij meer dan 12 levels verschil
- Tag + commit:   geen tag / (deze commit, zie git log "Forever: warn when nobody gets XP")
- Status:         staat op CurseForge (v5.4.0)
- Mag op de site: nee (nog niet uit)
- Speler ziet:    Zit iemand in je groep meer dan 12 levels boven een vijand, dan zegt een rode regel onder het
                  groepspaneel dat niemand XP krijgt voor die vijand (Blizzards regel sinds 14 nov 2026). In de
                  dungeonlijst krijgen dungeons waar dat waarschijnlijk geldt een rood `*`. Niet in het spel gezien.
- Knoplabels:     FXP_TARGET_FMT, FXP_DUNGEON_FMT, FXP_LIST_NOTE_FMT
- Commando's:     /mh partytargets, /mh dungeons, /mh dungeons check
- Spel:           Forever

## 15 nov 2026 — Forever: uitnodiging voor de Forever-vragenlijst
- Tag + commit:   geen tag / 1f521e5
- Status:         staat op CurseForge (v5.4.0)
- Mag op de site: nee (nog niet uit). De pagina /<taal>/survey/forever/ staat al live (site-chat, f476ce77; GEMETEN 200
                  in en/nl/de/fr/es/pt/ru).
- Speler ziet:    In Forever, op de tweede dag dat MH draait, één keer een vraag om een korte anonieme vragenlijst in te
                  vullen ("Show the link" / "Later" / "No thanks"). `/mh survey` geeft altijd de link. Niet in het spel
                  gezien.
- Knoplabels:     FSURVEY_POPUP_TEXT, FSURVEY_COPY_TITLE, SURVEY_SHOW_LINK, SURVEY_LATER, SURVEY_NEVER
- Commando's:     /mh survey
- Spel:           Forever

## 15 nov 2026 — Forever: dungeonlijst per zone, vinkje "alleen voor mijn level", coördinaten
- Tag + commit:   geen tag / b7d9360 + efe3b9d (regel nagetekend door Bouwchat 15-11)
- Status:         staat op CurseForge (v5.4.0)
- Mag op de site: nee (nog niet uit)
- Speler ziet:    "Dungeons in Forever" (`/mh dungeons`) toont kopjes per zone; een vinkje toont alleen wat bij je level
                  past (tot 2 levels hoger, oranje "+N"); de kolom Entrance toont de plek als getallen. Niet in het spel gezien.
- Knoplabels:     FDUNG_ONLY_MINE_FMT, FDUNG_ZONE_FMT, FDUNG_NONE_MINE
- Commando's:     /mh dungeons
- Spel:           Forever

## 15 nov 2026 — Talen: spelwoorden zoals het spel ze noemt
- Tag + commit:   geen tag / efe3b9d, 041316d, 3d20a27, 9f2964c, 460c984, dfac3b5
- Status:         staat op CurseForge (v5.4.0)
- Mag op de site: nee (nog niet uit). Let op voor de site-teksten: dezelfde regel geldt (Rob, 15 nov: "de plus en alle
                  andere vaste spelnamen, krijg je in elke taal de naam uit het spel").
- Speler ziet:    In de/fr/es/pt/it/ru (en esMX) heten Mythic+, Raid, Great Vault, Dungeon, Renown, Heroic/Mythic, Season,
                  Keystone, item level, delve-tier, crests, Coffer Keys, LFR, Timewalking, PvP en het toetsenmenu zoals de
                  client van die taal ze toont (gemeten in Blizzards data). Voorbeelden: de "Mythisch+", "Schlachtzug",
                  "Große Schatzkammer"; pt "Série" voor seizoen. Niet in het spel gezien.
- Knoplabels:     (veel; o.a. MPLUS_VIEW, TAB_DELVES, CODEX_CUR_DAWN_TITLE)
- Commando's:     geen
- Spel:           allebei

## 14 nov 2026 — Forever: Horde/Alliance-embleem in "Your characters"
- Tag + commit:   geen tag / 43d4e76 (regel 15 nov nagetekend; de regie zag hem ontbreken)
- Status:         staat op CurseForge (v5.4.0)
- Mag op de site: nee (nog niet uit; Rob test eerst)
- Speler ziet:    In "Your characters" (`/mh alts`) staat vóór elk character het Horde- of Alliance-embleem. Een character
                  waar je sinds deze versie nog niet op inlogde krijgt een grijs "?" tot je er één keer op inlogt.
                  Niet in het spel gezien.
- Knoplabels:     FCHARS_SIDE_UNKNOWN
- Commando's:     /mh alts
- Spel:           Forever

## 14 nov 2026 — Forever: dungeons voor jouw level + pijl naar de ingang
- Tag + commit:   geen tag / (deze commit, na c728fc6)
- Status:         staat op CurseForge (v5.4.0)
- Mag op de site: nee (nog niet uit; Rob test eerst)
- Speler ziet:    In "Do this now" een regel welke dungeons nu bij je level passen, met een knop "Dungeons". Dat venster
                  toont alle Forever-dungeons met level en ingang (groen = past nu) en een knop Route per dungeon: de pijl
                  wijst de ingang aan, met boot/zeppelin als dat moet. Ingangen van HandyNotes Dungeon & Raid Locations
                  (MIT). 15 nov: sinds HandyNotes-versie 1.02 komen álle ingangen daarvandaan (het sterretje voor
                  "van internet" is weg). 15 nov ook: de lijst staat per zone (kopjes die je open en dicht klikt), met
                  bovenaan een vinkje "alleen voor mijn level" (ook tot 2 levels hoger, oranje met +N); haal je het
                  weg, dan zie je alles. Niet in het spel gezien.
- Knoplabels:     FDUNG_TITLE, FDUNG_BTN, FDUNG_ROUTE, FDUNG_ONLY_MINE_FMT
- Commando's:     /mh dungeons
- Spel:           Forever

## 14 nov 2026 — RELEASE 5.3.0 (Midnight + Forever)
- Tag + commit:   v5.3.0 / c728fc6. GEMETEN in de CurseForge-API (14 nov): file 9617031 `MidnightHelper-v5.3.0.zip`
                  (12.0.7–12.1.7) en 9617039 `MidnightHelper-v5.3.0-forever.zip` (1.60.1), beide releaseType 1, status 4.
                  Release-run GitHub 43631449366: geslaagd.
- Status:         staat op CurseForge
- Mag op de site: Rob gaf de go voor de release, rechtstreeks in de bouwchat, letterlijk: "go en dan 5.3.0 , denk ook
                  aan de site en evt description". Live zetten op de site: volgens jullie eigen afspraak met Rob.
- Speler ziet:    alles in `RELEASE_NOTES.md` (= `docs/CURSEFORGE_5.3.0.md`): één venster bij het inloggen (regel
                  hieronder), plus kleine fixes (deDE Eisenschmiede, frFR "Ton", titels vrij van "Dock to window").
                  Nieuwe zin in `CURSEFORGE_DESCRIPTION.md` ("Getting started": Welcome-venster); Rob plakt hem zelf.
                  Geen beta.
- Spel:           allebei (twee bestanden: Retail + `-forever`)

## 13 nov 2026 — Allebei: het keuzevenster wordt één overzicht bij het inloggen
- Tag + commit:   v5.3.0 (c728fc6) / gebouwd in 2ef8724 … d6c0d31 (o.a. 168181b, 1cf57d2, 4fef65f, fcf82a7)
- Status:         staat op CurseForge
- Mag op de site: zie RELEASE 5.3.0 hierboven. Getest door Rob: nieuw Forever-character, bestaand Forever-character en
                  nieuw Midnight-character (14 nov).
- Speler ziet:    Eén venster bij het inloggen in plaats van losse vragen. Nieuwe speler of nieuw character: titel
                  "Welcome", met kaartjes voor wat bij dit character hoort (in Forever: welke richting, de bar layout of
                  het toetsenblok). Na een update: "New in this version" met Aan/Uit-kaartjes voor de schermpjes (quick
                  bar, Fast Mark-balk, buff-icoon, minimapknop; in Forever ook het groepspaneel en "Do this now"). Je ziet
                  elk kaartje één keer; het telt pas als gezien als je het venster zelf sluit. Te hoog: schuifbalk.
                  Niet (helemaal) in het spel gezien.
- Knoplabels:     NEWC_WELCOME_TITLE, NEWC_TITLE, NEWC_BAR_HEAD, NEWC_ON, NEWC_OFF
- Commando's:     /mh new
- Spel:           allebei (richting en bar layout alleen in Forever)

## 13 nov 2026 — RELEASE 5.2.0 (Midnight + Forever)
- Tag + commit:   v5.2.0 / 65ca28a. GEMETEN in de CurseForge-API (13 nov): file 9587203 `MidnightHelper-v5.2.0.zip`
                  (12.0.7–12.1.7) en 9587210 `MidnightHelper-v5.2.0-forever.zip` (1.60.1), beide releaseType 1, status 4.
                  Release-run GitHub 43380670872: geslaagd; Wago en GitHub-release hebben allebei de zips.
- Status:         staat op CurseForge
- Mag op de site: Rob gaf de go voor de ADDON-release (via sparring, letterlijk: "je krijgt nu een go voor een release
                  voor alles"). De go voor de SITE kreeg de site-chat zelf van Rob (gemeld door chat addons-dc, 13 nov).
- Speler ziet:    alles in `RELEASE_NOTES.md` (= `docs/CURSEFORGE_5.2.0.md`); per functie de 12 regels hieronder (allemaal
                  "getagd"). Ook: nieuwe `CURSEFORGE_DESCRIPTION.md` (f6631bb), Rob plakt hem zelf. Geen beta.
                  Rob: "ik heb tot nutoe alles bekeken". Eigen toetsenlijst in Forever: 4 regels (getest door Rob).
- Spel:           allebei (twee bestanden: Retail + `-forever`)

## 12 nov 2026 — Forever: oude rank licht op, op je knop
- Tag + commit:   v5.2.0 (65ca28a) / gebouwd in (deze commit)
- Status:         staat op CurseForge
- Mag op de site: zie RELEASE 5.2.0 bovenaan
- Speler ziet:    Een knop op Blizzards balken die nog een lagere rank cast, krijgt een rustige oranje rand met een
                  pijltje omhoog: fel als je de nieuwe rank net leerde, zacht als je de lage rank er zelf neerzette.
                  Standaard aan. Zwijgt als Glowing Bars geladen is. Niet in het spel gezien.
- Knoplabels:     SET_FOREVER_RANKGLOW_TITLE
- Commando's:     /mh ranks, /mh ranks glow on|off
- Spel:           Forever

## 12 nov 2026 — Forever: "Your characters"
- Tag + commit:   v5.2.0 (65ca28a) / gebouwd in (deze commit)
- Status:         staat op CurseForge
- Mag op de site: zie RELEASE 5.2.0 bovenaan
- Speler ziet:    Een venster met al je characters op een rij: level en class, goud (met het totaal), beroepen met skill,
                  je gekozen richting, wanneer je ze het laatst speelde, en hoeveel spells klaarliggen bij de trainer. Een
                  character staat erin na één login. Niet in het spel gezien.
- Knoplabels:     FCHARS_TITLE, FCHARS_COL_TRAINER, FCHARS_TOTAL_FMT
- Commando's:     /mh alts
- Spel:           Forever

## 12 nov 2026 — Allebei: venster "Nieuw in deze versie: jouw keuze"
- Tag + commit:   v5.2.0 (65ca28a) / gebouwd in (deze commit)
- Status:         staat op CurseForge
- Mag op de site: zie RELEASE 5.2.0 bovenaan
- Speler ziet:    Na een update één venster met kaartjes om zelf te kiezen, in plaats van de changelog: "Do this now"
                  (Forever, drie standen), het groepspaneel aan/uit (Forever), en vaste toetsen voor wie het toetsenblok
                  nog niet heeft ("Show me" opent eerst het plan, zet zelf niets). Wegklikken verandert niets. Niet in het
                  spel gezien.
- Knoplabels:     NEWC_TITLE, NEWC_KEYS_BTN, NEWC_MORE, NEWC_ON, NEWC_OFF, NEWC_CHANGELOG_BTN
- Commando's:     /mh new
- Spel:           allebei ("Do this now" en het groepspaneel in Forever, "Party targets" in Midnight, toetsen in allebei)

## 12 nov 2026 — Forever: uitleg per beroep
- Tag + commit:   v5.2.0 (65ca28a) / gebouwd in (deze commit)
- Status:         staat op CurseForge
- Mag op de site: zie RELEASE 5.2.0 bovenaan
- Speler ziet:    In "Profession trainers" staat boven de trainers een kaartje per beroep: wat het doet, hoofd- of bijberoep,
                  gereedschap met "Where to buy", waar spelersgidsen het bij zetten, en de rangen. "Do this now" zegt of
                  je nog een hoofdberoep kunt leren. Niet in het spel gezien.
- Knoplabels:     FPROFG_BUY, FPROF_TITLE
- Commando's:     /mh trainers
- Spel:           Forever

## 12 nov 2026 — Forever: venster "Do this now"
- Tag + commit:   v5.2.0 (65ca28a) / gebouwd in (deze commit)
- Status:         staat op CurseForge
- Mag op de site: zie RELEASE 5.2.0 bovenaan
- Speler ziet:    Een klein venster met wat je nu kunt doen (spells bij je trainer, oude ranks, wapens, een ontbrekende
                  buff, ontbrekend gereedschap) en de trainer-spells van de komende 3 levels. Standaard alleen als er iets
                  te doen is. Niet in het spel gezien.
- Knoplabels:     FDONOW_TITLE, SET_FOREVER_DONOW_TITLE
- Commando's:     /mh donow, /mh donow check, /mh donow auto|always|off
- Spel:           Forever

## 12 nov 2026 — Forever: wat jouw richting nodig heeft
- Tag + commit:   v5.2.0 (65ca28a) / gebouwd in (deze commit)
- Status:         staat op CurseForge
- Mag op de site: zie RELEASE 5.2.0 bovenaan
- Speler ziet:    Heb je een richting gekozen, dan staat bovenaan "How you play" wat die nodig heeft: zwaarste pantser,
                  welk wapen spelersgidsen noemen, en welke spells alleen met een schild, dolk of afstandswapen werken.
                  /mh weapons zet een groen + bij de wapensoorten die passen. Niet in het spel gezien.
- Knoplabels:     FDIRB_HEAD_FMT, FWEAP_DIR_FIT_FMT
- Commando's:     /mh play, /mh weapons, /mh direction
- Spel:           Forever

## 12 nov 2026 — Forever: klein groepspaneel
- Tag + commit:   v5.2.0 (65ca28a) / gebouwd in (deze commit)
- Status:         staat op CurseForge
- Mag op de site: zie RELEASE 5.2.0 bovenaan
- Speler ziet:    Een klein paneel met je groep (standaard uit): klik = doelwit, rechtsklik = je dispel op die speler,
                  en Blizzards rode rand als iemand iets heeft wat jij kunt weghalen. Niet in het spel gezien.
- Knoplabels:     SET_FOREVER_PARTY_TITLE, FPARTY_TITLE
- Commando's:     /mh partytargets, /mh partytargets check
- Spel:           Forever

## 12 nov 2026 — Forever: gereedschap vergeten → waar je het koopt
- Tag + commit:   v5.2.0 (65ca28a) / gebouwd in (deze commit)
- Status:         staat op CurseForge
- Mag op de site: zie RELEASE 5.2.0 bovenaan
- Speler ziet:    Zegt het spel "Requires Skinning Knife" (of Mining Pick, Blacksmith Hammer, een hengel), dan noemt MH meteen
                  de dichtstbijzijnde verkoper met "Show the way". Ook als je het beroep al lang had. Niet in het spel gezien.
- Knoplabels:     FVEND_TIP_WAY, SET_FOREVER_TOOLNEED_TITLE
- Commando's:     /mh vendor, /mh vendor check, /mh vendor tip on|off
- Spel:           Forever

## 12 nov 2026 — Forever: "Which way do you want to go?" (je richting kiezen)
- Tag + commit:   v5.2.0 (65ca28a) / gebouwd in (deze commit)
- Status:         staat op CurseForge
- Mag op de site: zie RELEASE 5.2.0 bovenaan
- Speler ziet:    In WoW Forever vraagt MH na het inloggen welke van de drie talentbomen van je class je wilt, elk met één
                  gewone zin. Overslaan mag ("Later", "Never ask again"), wisselen kan altijd. Nog niets anders gebruikt die
                  keuze. Niet in het spel gezien.
- Knoplabels:     FDIR_ASK_TITLE, FDIR_LATER, FDIR_NEVER, FDIR_CLEAR, FDIR_HOWTO_BTN_FMT, SET_FOREVER_DIRECTION_TITLE
- Commando's:     /mh direction, /mh direction check
- Spel:           Forever

## 12 nov 2026 — Alle ontbrekende buffs, en waarom MH deze kiest
- Tag + commit:   v5.2.0 (65ca28a) / gebouwd in (deze commit)
- Status:         staat op CurseForge
- Mag op de site: zie RELEASE 5.2.0 bovenaan
- Speler ziet:    Het buff-icoon toont naast zich kleine icoontjes voor de andere buffs die missen. De tooltip zegt waarom MH
                  deze kiest (die je het laatst castte, of de eerste die je kent). Niet in het spel gezien.
- Knoplabels:     MBUFF_TIP_ALSO, MBUFF_TIP_EXTRA
- Commando's:     /mh buffs (Forever), /mh mbuff (Midnight)
- Spel:           allebei

## 12 nov 2026 — Eén schakelaar "Move" voor alle MH-onderdelen
- Tag + commit:   v5.2.0 (65ca28a) / gebouwd in (deze commit)
- Status:         staat op CurseForge
- Mag op de site: zie RELEASE 5.2.0 bovenaan
- Speler ziet:    Eén schakelaar laat alle MH-onderdelen op je scherm zien met een groen vakje "Drag me". Sleep ze waar je
                  wilt; in een gevecht gaat het vanzelf uit. Niet in het spel gezien.
- Knoplabels:     SET_MOVE_TITLE, MOVE_DRAG_FMT
- Commando's:     /mh move, /mh move why
- Spel:           allebei

## 12 nov 2026 — Groepspaneel: rechtsklik op het doelwit is een stop-spell als je geen purge hebt (Midnight)
- Tag + commit:   v5.2.0 (65ca28a) / gebouwd in (deze commit)
- Status:         staat op CurseForge
- Mag op de site: zie RELEASE 5.2.0 bovenaan
- Speler ziet:    In het Party targets-paneel: rechtsklik op het doelwit van een groepslid. Heb je een purge (Priest,
                  Mage, Shaman, Hunter), dan blijft dat de purge. Zo niet, dan is het nu je interrupt (bv. Rebuke op
                  een Prot Paladin). Specs zonder allebei: nog steeds niets. Niet in het spel gezien.
- Knoplabels:     geen nieuwe
- Commando's:     /mh partytargets, /mh glow (diagnose)
- Spel:           Midnight

## 11 nov 2026 — De tooltip zegt voor welk beroep een item een ingrediënt is (Forever én Midnight)
- Tag + commit:   v5.2.0 (65ca28a) / gebouwd in (deze commit)
- Status:         staat op CurseForge
- Mag op de site: zie RELEASE 5.2.0 bovenaan
- Speler ziet:    Op een ingrediënt staat onderaan de tooltip bv. "MH: Used for Cooking (you have it)". Groen als je een
                  van die beroepen hebt, grijs als je er geen hebt. Ook in je tas, niet alleen bij de verkoper. In
                  Midnight alleen voor Midnight-ingrediënten. *(Forever getest door Rob, 11 nov; Midnight nog niet)*
- Knoplabels:     FUSE_TIP_FMT, FUSE_HAVE_IT, FUSE_HAVE_FMT
- Commando's:     /mh usedfor [on|off]
- Spel:           allebei

## 11 nov 2026 — RELEASE 5.1.0 (Midnight + Forever)
- Tag + commit:   v5.1.0 / ef2b38e (tag gepusht 11 nov ~13:20 NL-tijd). GEMETEN in de CurseForge-API: file 9556823
                  `MidnightHelper-v5.1.0.zip` (12.0.7–12.1.7) en 9556853 `MidnightHelper-v5.1.0-forever.zip` (1.60.1),
                  beide releaseType 1 (Release), status 4. Release-run GitHub: geslaagd.
- Status:         staat op CurseForge
- Mag op de site: Rob gaf de go voor de ADDON-release ("je krijgt een go om het live te zetten … Zowel voor forever als
                  voor midnight"). Een aparte go voor de SITE heeft de bouwchat niet gekregen: vraag Rob.
- Speler ziet:    alles in `RELEASE_NOTES.md` (= `docs/CURSEFORGE_5.1.0.md`); per functie de regels hieronder (allemaal
                  "getagd"). Geen beta, Robs reden: *"Beta mensen reageren nooit. Zeker niet in de forever versie."*
- Spel:           allebei (twee bestanden: Retail + `-forever`)

## 11 nov 2026 — ANTWOORD op BOUW_VRAAG (11 nov): `release_text_check.py` hergebruiken op een tag
- **Importeerbaar: ja.** GEMETEN: op moduleniveau staan alleen regexen en functies; `main()` draait alleen onder
  `if __name__ == "__main__"` (regel 171). Importeren doet geen werk.
- **Op een tag: ja, zonder dat wij iets veranderen.** `routed_words(root)` en `locale_index(root)` lezen gewone
  bestanden onder de map die je als `root` meegeeft (`Core.lua`, `Modules/**`, `Locales/*.lua`). Zet de tag dus eerst in
  een tijdelijke map en geef die map mee, bv. `git -C "<addon-repo>" archive <tag> Core.lua Modules Locales` uitpakken
  in een temp-map (of `git worktree add <temp> <tag>`). Dan zijn de regels precies die van onze check [22], op die tag.
- **Let op het verschil dat jullie zelf noemden:** `locale_index` leest álle `Locales/*.lua` (ook vertalingen), niet
  alleen `enUS.lua`; `routed_words` kijkt alleen naar routing-patronen (strenger dan "elk gequote Lua-woord"). Wie die
  twee gebruikt, krijgt dus onze, strengere regels.
- **Liever `git show <tag>:<pad>` binnen de functies?** Dat kan als optionele lezer-parameter; dat is een wijziging in
  ons script en vraagt Robs ja. Met de temp-map is het niet nodig.
- Status: beantwoord door de bouwchat, 11 nov.

## 11 nov 2026 — MH zegt het als je net een upgrade oppakt
- Tag + commit:   v5.1.0 (ef2b38e) / gebouwd in (deze commit)
- Status:         staat op CurseForge
- Mag op de site: nee
- Speler ziet:    Komt er gear in je tas die duidelijk beter is dan wat je draagt, dan zegt een kort bericht op je scherm
                  waarom: "Upgrade in your bags: [Snow Boots] — +3 Strength over what you wear (main stats for a
                  Paladin)." Je hoeft je tas niet meer open te houden. *(niet in het spel getest)*
- Knoplabels:     PICKUP_FMT
- Commando's:     /mh pickup (aan/uit en de laatste beslissing)
- Spel:           Midnight + Forever

## 11 nov 2026 — `/mh selftest`: MH kijkt of zijn eigen spelnummers in jouw spel bestaan
- Tag + commit:   v5.1.0 (ef2b38e) / gebouwd in (deze commit)
- Status:         staat op CurseForge
- Mag op de site: nee (vooral een hulpmiddel voor ons; misschien later als "ondersteuning")
- Speler ziet:    `/mh selftest` → "all 1164 numbers exist in this game" of welke niet. Zegt óf iets bestaat, niet of
                  het werkt. Ook: het kick/dispel-icoon (`/mh prompt`) kan nu met Shift+scroll groter/kleiner.
                  *(niet in het spel getest)*
- Knoplabels:     CMDLIST_SELFTEST
- Commando's:     /mh selftest
- Spel:           Midnight + Forever

## 11 nov 2026 — Forever: een groene regel in de tooltip zegt waarom gear beter is
- Tag + commit:   v5.1.0 (ef2b38e) / gebouwd in (deze commit)
- Status:         staat op CurseForge
- Mag op de site: nee
- Speler ziet:    Muis op gear die beter is dan wat je draagt: "MH: +3 Strength, +2 Stamina over what you wear (main
                  stats for a Paladin)." Geen regel bij slechtere gear of gear die je niet kunt dragen. *(niet in het
                  spel getest)*
- Knoplabels:     FGEAR_TIP_FMT
- Commando's:     /mh geartip (aan/uit en de laatste beslissing)
- Spel:           Forever

## 11 nov 2026 — De buff-melding noemt de buff en zegt wat je moet doen
- Tag + commit:   v5.1.0 (ef2b38e) / gebouwd in (deze commit)
- Status:         staat op CurseForge
- Mag op de site: nee
- Speler ziet:    Onder het buff-icoon staat geen rood "MISSING" meer maar een zin in goud, bijvoorbeeld "Blessing of
                  Might is not on you. Click the icon to cast it." In een gevecht: "… Cast it from your bars." Forever:
                  een Greater Blessing telt nu ook als aanwezig. *(niet in het spel getest)*
- Knoplabels:     MBUFF_TXT_MISSING_SAY, MBUFF_TXT_AURA_SAY, MBUFF_SAY_CLICK, MBUFF_SAY_IN_COMBAT
- Commando's:     /mh buffs (Forever, toont de zin), /mh mbuff
- Spel:           Midnight + Forever

## 11 nov 2026 — Forever: de pijl leert waar trainers en verkopers echt staan
- Tag + commit:   v5.1.0 (ef2b38e) / gebouwd in (deze commit)
- Status:         staat op CurseForge
- Mag op de site: nee
- Speler ziet:    Praat je met een trainer of verkoper, dan onthoudt MH waar die staat, en de pijl wijst er voortaan
                  precies heen (op al je characters). Vlakbij zegt de pijl "You're there: look around, they stand right
                  here." *(niet in het spel getest)*
- Knoplabels:     FARROW_NEAR_NPC
- Commando's:     /mh travel (toont hoeveel plekken geleerd zijn)
- Spel:           Forever

## 11 nov 2026 — Forever: MH zegt welke spells van een class-quest komen
- Tag + commit:   v5.1.0 (ef2b38e) / gebouwd in (deze commit)
- Status:         staat op CurseForge
- Mag op de site: nee
- Speler ziet:    Het trainervenster zegt bij een spell die eerst een quest-rank nodig heeft "(from a class quest, not from
                  the trainer)". De How you play-kaart zegt het bij Redemption, Aquatic Form en de Priest-rasspells, en dat
                  Judgement alleen werkt als er een seal aan staat. *(niet in het spel getest)*
- Knoplabels:     FTRAIN_NEEDS_QUEST_FMT
- Commando's:     /mh trainer
- Spel:           Forever

## 11 nov 2026 — Forever: waarschuwing als je zonder Hearthstone over het water reist
- Tag + commit:   v5.1.0 (ef2b38e) / gebouwd in (deze commit)
- Status:         staat op CurseForge
- Mag op de site: nee
- Speler ziet:    Gaat je route over het water (boot, zeppelin) en heb je geen Hearthstone in je tassen, dan zegt MH één keer
                  in de chat, en in het wapentrainer-venster, dat de weg terug dezelfde lange reis is. *(niet in het spel getest)*
- Knoplabels:     FTRAVEL_NO_HEARTH, FTRAVEL_NO_HEARTH_CHAT
- Commando's:     /mh travel (toont ook je aantal Hearthstones)
- Spel:           Forever

## 11 nov 2026 — Forever: de reisplanner, eerste stap gezien
- Status-update van de regel hieronder: Rob zag op 11 nov met een Horde-Paladin in Tirisfal de pijl en het venster naar
  de zeppelin naar Durotar wijzen *(getest door Rob, alleen de eerste stap)*. Nog steeds **alleen op main**.

## 10 nov 2026 — Forever: de pijl wijst de boot, zeppelin, tram of het portaal aan
- Tag + commit:   v5.1.0 (ef2b38e) / gebouwd in (deze commit)
- Status:         staat op CurseForge
- Mag op de site: nee
- Speler ziet:    Staat je doel op een ander continent, op Teldrassil, of in Ironforge terwijl jij in Stormwind bent, dan
                  wijst de pijl eerst naar de boot, de zeppelin, de Deeprun Tram of het roze portaal. Het wapentrainer-venster
                  beschrijft de weg vanaf waar jij staat. *(niet in het spel getest)*
- Knoplabels:     FTRAVEL_BOAT_FMT, FTRAVEL_TRAM_FMT, FTRAVEL_PORTAL_FMT, FTRAVEL_ZEPPELIN_FMT
- Commando's:     /mh travel
- Spel:           Forever

## 10 nov 2026 — Midnight: macro's tonen spellnamen in jouw taal
- Tag + commit:   v5.1.0 (ef2b38e) / gebouwd in ce48fb7
- Status:         staat op CurseForge
- Mag op de site: nee
- Speler ziet:    De oude Interrupt- en Utility-macro's in het Macro's-tabblad gebruiken de spellnamen van je eigen client
                  (Duits, Frans …). Op een Engelse client verandert niets. *(niet in het spel getest)*
- Knoplabels:     geen nieuwe
- Commando's:     /mh macros, /mh macrocheck
- Spel:           Midnight

## 10 nov 2026 — Midnight: "Top 5" macro's per spec + knop Maken
- Tag + commit:   v5.1.0 (ef2b38e) / gebouwd in d264e54
- Status:         staat op CurseForge
- Mag op de site: nee
- Speler ziet:    Het Macro's-tabblad opent op "Top 5": de vijf macro's die spelers het meest gebruiken voor jouw spec, in
                  jouw taal. Met Maken staat de macro meteen in je macroboek. *(niet in het spel getest)*
- Knoplabels:     MACROS_TYPE_TOP, MACROS_MAKE_BUTTON (uitleg: MACROS_TOP_SUBTITLE)
- Commando's:     /mh macros
- Spel:           Midnight

## 10 nov 2026 — Forever: handige macro's (algemeen, top 5 per klasse, top 3 per spec)
- Tag + commit:   v5.1.0 (ef2b38e) / gebouwd in a581be7, 163ccc7, ad39568, 36d6d00
- Status:         staat op CurseForge
- Mag op de site: nee
- Speler ziet:    Een venster met kant-en-klare macro's: algemene, de vijf populairste voor je klasse en de drie
                  populairste voor je spec, met uitleg waarom. De Attack-macro schiet nu ook voor hunters en wand-gebruikers.
                  *(Attack-macro melee getest door Rob; de rest niet)*
- Knoplabels:     FMAC_TITLE, FMAC_CLASS_HEADER_FMT, FMAC_SPEC_HEADER_FMT
- Commando's:     /mh macros, /mh mouseover
- Spel:           Forever

## 10 nov 2026 — Forever: wapentrainers
- Tag + commit:   v5.1.0 (ef2b38e) / gebouwd in 1d95a6c
- Status:         staat op CurseForge
- Mag op de site: nee
- Speler ziet:    Welke wapens je klasse kan leren, bij wie, wat het kost en vanaf welk level, met een pijl naar de trainer.
                  *(niet in het spel getest)*
- Knoplabels:     FWEAP_TITLE
- Commando's:     /mh weapons
- Spel:           Forever

## 10 nov 2026 — Forever: "Waar koop ik dit?" + tegels in de Ik-kamer
- Tag + commit:   v5.1.0 (ef2b38e) / gebouwd in 0e16b14, 51c4c03
- Status:         staat op CurseForge
- Mag op de site: nee
- Speler ziet:    Waar je beroepsgereedschap (hengel, mijnhouweel, mes, hamer …) en General Goods / Trade Supplies koopt,
                  dichtstbijzijnde eerst, met een pijl erheen. Leer je een beroep zonder gereedschap, dan noemt een klein
                  venster de dichtstbijzijnde verkoper. Tegels voor Handige macro's en Waar koop ik dit? in de Ik-kamer.
                  *(niet in het spel getest)*
- Knoplabels:     FVEND_TITLE
- Commando's:     /mh vendor, /mh vendor fishing|mining|skinning|hammer|tinder|thief|general|trade
- Spel:           Forever

## 9–10 nov 2026 — Forever: waarschuwing voor je hengel
- Tag + commit:   v5.1.0 (ef2b38e) / gebouwd in 85f7f5a, c6206e0
- Status:         staat op CurseForge
- Mag op de site: nee
- Speler ziet:    Een melding als je een vijand kiest terwijl je hengel nog in je handen is, met wat je terug moet zetten.
                  Geen WEAPON BUFF-melding meer met een hengel. *(niet in het spel getest)*
- Knoplabels:     FWARN_POLE_MSG
- Commando's:     /mh pole on, /mh pole off
- Spel:           Forever

## 9 nov 2026 — Forever: beroepentrainers + pijl naar een trainer
- Tag + commit:   v5.1.0 (ef2b38e) / gebouwd in e810976, 950a70d, 6a5bcc7
- Status:         staat op CurseForge
- Mag op de site: nee
- Speler ziet:    Een venster met elke beroepentrainer voor jouw kant, met een pijl erheen. De pijl stopt pas bij de trainer
                  waar hij naar wijst. *(niet in het spel getest)*
- Knoplabels:     FPROF_TITLE
- Commando's:     /mh trainers, /mh trainers <beroep>
- Spel:           Forever

## 9 nov 2026 — Forever: oude spell-ranks op je balken
- Tag + commit:   v5.1.0 (ef2b38e) / gebouwd in 8bee56e
- Status:         staat op CurseForge
- Mag op de site: nee
- Speler ziet:    MH vindt knoppen op je actiebalken die nog een oude rank casten en zet ze met één klik op de nieuwste.
                  *(getest door Rob: werkt, er was nog niets te vervangen)*
- Knoplabels:     FRANK_BTN_FMT, FRANK_BTN_TIP_TITLE
- Commando's:     /mh ranks, /mh ranks fix, /mh ranks auto on|off
- Spel:           Forever

## 9 nov 2026 — Forever: "Deze week in Forever" + Ik-kamer
- Tag + commit:   v5.1.0 (ef2b38e) / gebouwd in 5c745d3, 1ced625
- Status:         staat op CurseForge
- Mag op de site: nee
- Speler ziet:    Op de startpagina: wanneer de week- en dagreset is, welke feestdagen er vandaag zijn, je raid-lockouts.
                  De Ik-kamer toont zijn kaarten als raster. *(/mh week getest door Rob)*
- Knoplabels:     FWEEK_HEADER, TAB_HOME_FOREVER
- Commando's:     /mh week
- Spel:           Forever

## 9 nov 2026 — Midnight: 20 "Zo speel je"-kaarten bijgewerkt, niet laden in Talebound
- Tag + commit:   v5.1.0 (ef2b38e) / gebouwd in 65bc89c, 5173498
- Status:         staat op CurseForge
- Mag op de site: nee
- Speler ziet:    De speelkaarten van 20 specs volgen de gidsen van eind oktober. MH laadt niet in Talebound (12.1.7).
                  *(laden getest door Rob)*
- Knoplabels:     geen nieuwe
- Commando's:     geen nieuwe
- Spel:           Midnight

## 9 nov 2026 — Midnight: 12.1.7 klaargezet (VERBORGEN tot de patch)
- Tag + commit:   v5.1.0 (ef2b38e) / gebouwd in 65bc89c, 5c745d3
- Status:         staat op CurseForge
- Mag op de site: nee — ook na de release niet vóór patch 12.1.7 live is: de spelers zien het pas dan.
- Speler ziet:    Codex-artikelen Turbulent Timeways VI en Lorewalking, en de mount-teller Timeways VI. Verborgen tot de
                  client 12.1.7 (interface 120107 / achievement 64207) is.
- Knoplabels:     MOUNTPROG_TIMEWAYS6_HOWTO
- Commando's:     geen
- Spel:           Midnight

## 8 nov 2026 — release 5.0.2
- Tag + commit:   v5.0.2 / 18e5787 (tag-object d279d3e)
- Status:         staat op CurseForge — GEMETEN 10 nov via de CurseForge-API: `MidnightHelper-v5.0.2.zip` (12.0.7–12.1.7)
                  en `MidnightHelper-v5.0.2-forever.zip` (1.60.1), allebei Release, 8 nov 12:36/12:37 UTC.
- Mag op de site: ja — staat op CurseForge. (Robs letterlijke go voor de site staat niet in dit bestand; die liep
                  toen via SendMessage.)
- Speler ziet:    zie `RELEASE_NOTES.md` / `docs/CURSEFORGE_5.0.2.md`.
- Knoplabels:     —
- Commando's:     —
- Spel:           allebei
