# Raidgids: clientnamen in de/fr/es/esMX/pt/ru — meting 16 dec 2026 (Bouwchat 16-12 (4))

Opdracht: Sparring 16-12, vaste ja controleronde (hele soort). Bron: wago.tools DB2 **SpellName** per locale,
Forever build **1.60.1.71427**. Positieve controle in dezelfde run: 18435 enUS "Flame Breath" → deDE "Flammenatem".
Script: scratch `raidnames.py` (alle FDG_ONY/BAR/HY-regels van enUS naast de 5 packs + esMX).

## Uitkomst (GEMETEN)
- **Onyxia**: alle spellnamen al clientnaam. Plaatsen (AreaTable 3, 46, 340, 618, 16) en npc 9562/9077 (Wowhead
  Forever frFR) kloppen al, ook frFR "Terres ingrates (Badlands)" en ptBR "Karrath" (= clientnaam).
- **Hyjal**: alle spellnamen al clientnaam, BEHALVE FDG_HY_1_D1 Wild Slash (de Wildes Schlitzen, fr Entaille sauvage,
  es/esMX Tajo salvaje, pt Esmagamento Selvagem, ru Дикий замах) en FDG_HY_1_D2 Heaven's Wrath (de Zorn des Himmels,
  fr Courroux des cieux, es/esMX Cólera celestial, pt Ira do Céu, ru Гнев Небес) — zelf gerepareerd (eerst over het
  hoofd gezien; de tweede meting na de schrijvers vond ze).
- **Barrow Deeps**: 25 spellnamen in bazen 1-8 stonden nog Engels in alle 5 packs (tabel hieronder).
- **Bazen- en add-namen** (Khalith, Broodweaver, Kathris, Gharalis, Nythus, Foglurker, Treants, Druid of the Claw …):
  Wowhead Forever geeft voor deDE "[Sonya Darkhallow]", "[Kathris]" (haken = nog geen vertaling, npc 259912/250077).
  NIET te meten → blijven Engels. Adds die als spell bestaan (Corrupted Tears, Avatar/Spirits of Vengeance): spellnaam
  ≠ bewezen npc-naam (ruRU "Оскверненные разрывы" = "scheuren") → blijven Engels.
- "Blizzard" in FDG_ONY_INFO_FIRE en FDG_BAR_INFO_UMBRINOTH = het bedrijf, geen spell → blijft.

## Gemeten namen Barrow Deeps (id = raid-spell; anders alle id's met die enUS-naam, overal gelijk)

| enUS | deDE | frFR | esES | esMX | ptBR | ruRU |
|---|---|---|---|---|---|---|
| Bitter Cold (1302609) | Bittere Kälte | Froid cinglant | Frío extremo | Frío intenso | Frio Implacável | Лютый холод |
| Rime Slam | Raureifschlag | Heurtoir de givre | Embate de helada blanca | = esES | Batida de Geada | Заиндевелый удар |
| Frigid Squall | Frostige Böe | Ouragan algide | Borrasca gélida | = esES | Borrasca Frígida | Ледяной порыв |
| Blizzard (spell) | Blizzard | Blizzard | Ventisca | Ventisca | Nevasca | Снежная буря |
| Furious Smash | Wütendes Schmettern | Choc furieux | Machaque furioso | = esES | Esmagamento Furioso | Бешеный удар |
| Snowlder Toss | Eisbrockenwurf | Jet de bloc de glace | Lanzamiento de roca helada | Lanzamiento de arrasanieve | Arremesso de Nevegulho | Бросок снежной массы |
| Stalagmite Upheaval (4 van 5 id's) | Stalagmitenumbruch | Soulèvement de stalagmite | Agitación de estalagmitas | Agitación de estalagmita | Revolta de Estalagmite | Сталагмитовый сдвиг |
| Chain Lightning (nieuwe id's) | Kettenblitzschlag | Chaîne d’éclairs | Cadena de relámpagos | = esES | Cadeia de Raios | Цепная молния |
| Coiled Gallows | Gewundene Galgen | Gibets enroulés | Horca enrollada | Horca retorcida | Forca Enroscada | Витая виселица |
| Ruinous Blight | Zermürbende Seuche | Chancre ruineux | Añublo ruinoso | Peste ruinosa | Praga Ruinosa | Разрушительная гниль |
| Dreadful Pierce | Furchtbares Durchbohren | Perforation effroyable | Perforación espantosa | Estocada espantosa | Perfuração Pavorosa | Ужасающее пронзание |
| Power Overwhelming | Überwältigende Macht | Puissance accablante | Poder sobrecogedor | = esES | Poder Esmagador | Переполняющая мощь |
| Merciless Flood | Gnadenlose Flut | Inondation impitoyable | Inundación implacable | Inundación despiadada | Inundação Impiedosa | Безжалостный потоп |
| Hydraulic Press | Hydraulische Presse | Presse hydraulique | Prensa hidráulica | = esES | Prensa Hidráulica | Гидравлический пресс |
| Geode Pulse | Geodenpuls | Géode palpitante | Pulso de geoda | Geoda con pulso | Pulso de Geodo | Пульсирующая жеода |
| Crystal Breaker | Kristallbrecher | Brise-cristal | Rompecristales | = esES | Rachador de Cristal | Разбивание кристалла |
| Jagged Wounds | Reißwunden | Blessures sanguinolentes | Heridas dentadas | = esES | Feridas Feias | Рваные раны |
| Runic Tempest | Runensturm | Tempête runique | Tempestad rúnica | = esES | Tempestade Rúnica | Руническая буря |
| Arcane Orb | Arkane Kugel | Orbe arcanique | Orbe Arcano | Orbe arcano | Orbe Arcano | Чародейская сфера |
| Arcane Vulnerability (1298674) | Arkanverwundbarkeit | Vulnérabilité aux arcanes | Vulnerabilidad Arcana | Vulnerabilidad arcana | Vulnerabilidade ao Arcano | Уязвимость к тайной магии |
| Overflowing Mana | Überfließendes Mana | Mana débordant | Maná rebosante | = esES | Mana Transbordante | Избыток маны |
| Time Stop (1297966) | Zeitstopp | Arrêt du temps | Detener tiempo | Detener tiempo | Parar o Tempo | Остановка времени |
| Heartbreak | Gebrochenes Herz | Bris du cœur | Corazón partido | Descorazonar | Coração Partido | Разбитое сердце |
| Passion Nova | Nova der Leidenschaft | Nova de passion | Nova de pasión | = esES | Nova da Paixão | Звезда страсти |
| Shadow Strike (1292387) | Schattenhieb | Attaque d’ombre | Golpe de las Sombras | = esES | Golpe Sombrio | Теневой удар |

## esMX bij Hyjal en Onyxia (GEMETEN, zelfde run)
esMX-namen die afwijken van esES: Flame Breath "Aliento de llamas" (override bestond al), Knock Away "Empujar",
Taunt "Provocar", Shrouding Bolt "Descarga de velo", Shriek "Chillido", Tortured Mind "Mente atormentada",
Mass Insect Swarm "Enjambre de insectos enorme", Dreamless Waking "Despertar sin sueños", Emerald Lightning
"Relámpago esmeralda", Dreamfall "Azotasueño", Convoke the Spirits "Convocar los espíritus", Dreadful Screech
"Chirrido aterrador", Bloom "Florecer", Primal Attraction "Atracción primigenia", Shadow Barrage "Tromba de las sombras",
Avatar of Vengeance n.v.t. (blijft Engels).
