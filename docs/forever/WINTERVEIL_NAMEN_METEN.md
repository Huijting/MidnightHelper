# Winter Veil: namen per taal — GEMETEN 19 dec 2026

Bouwchat 19-12, op Sparring 19-12 (Robs ja van 18 dec: *"Begin maar met maken zover je kan"*). De 26 FWV_-teksten
staan nu in deDE, frFR, esES, ptBR (`Locales/Translations2026.lua`), ruRU (`Locales/ruRU.lua`) en de esMX-woorden
(`Locales/esMX.lua`). Geen itIT: Forever heeft geen Italiaanse client (vaste regel van elk Forever-blok). Vertaald door
de bouwchat, niet door een moedertaalspreker.

## Bronnen (alles GEMETEN 19 dec 2026)
- wago.tools, Forever-build 1.60.1.71542: AreaTable (zones), ItemSparse (items), SkillLine 185 (Cooking),
  Holidays 141 → HolidayNames 14 (de feestnaam), GlobalStrings FACTION_ALLIANCE / FACTION_HORDE / ELITE.
- Wowhead Forever-tooltips per taal (`nether.wowhead.com/forever/tooltip`): NPC-namen + ondertitel, quest 8827,
  object 180715 (Holly Preserver).
- Meetscripts: scratchpad `wv_names.py` en `wv_names2.py` van Bouwchat 19-12 (via `scratch`).

## Gemeten namen
| | deDE | frFR | esES | ptBR | ruRU |
|---|---|---|---|---|---|
| Feast of Winter Veil | Winterhauchfest | Voile d'hiver | El festín del Festival de Invierno | Festa do Véu de Inverno | Зимний Покров |
| Greatfather Winter 13444 | Altvater Winter | Grandpère Hiver | Gran Padre Invierno | Papai Inverno | Дедушка Зима |
| Wonderform Operator 15732 | Bediener des Wunderformers | Technicien du Fabuloforme | Operador Formavillosa | Operador do Formaneiro | Оператор Чудоформера |
| Smokywood Pastures (ondertitel) | Kokelwälder | Gourmandises Fumebois | Pastos de Bosquehumeante | Fazenda Bosque Defumado | Пастбища Дымного Леса |
| Winter's Presents (q 8827) | Winters Geschenke | Des cadeaux d'hiver | Regalos invernales | Presentes de inverno | Подарки Дедушки Зимы |
| Ironforge / Stormwind | Ironforge / Sturmwind | Forgefer / Hurlevent | Forjaz / Ciudad de Ventormenta | Altaforja / Ventobravo | Стальгорн / Штормград |
| Thunder Bluff / Undercity | Thunder Bluff / Undercity | Thunder Bluff / Fossoyeuse | Cima del Trueno / Entrañas | Penhasco do Trovão / Cidade Baixa | Громовой Утес / Подгород |
| Alterac Mountains / Searing Gorge | Alteracgebirge / Sengende Schlucht | Montagnes d'Alterac / Gorge des Vents brûlants | Montañas de Alterac / La Garganta de Fuego | Montanhas de Alterac / Garganta Abrasadora | Альтеракские горы / Тлеющее ущелье |
| Gingerbread Cookie 17197 | Lebkuchen | Biscuit de pain d'épice | Galleta de jengibre | Biscoito de Gengibre | Имбирное печенье |
| Ice Cold Milk 1179 | Eiskalte Milch | Lait glacé | Leche fría como el hielo | Leite Gelado | Ледяное молоко |
| Holiday Spices 17194 | Festtagsgewürze | Epices spéciales | Especias de vacaciones | Temperos Festivos | Праздничные пряности |
| Small Egg 6889 | Kleines Ei | Petit oeuf | Huevo pequeño | Ovo Pequeno | Небольшое яйцо |
| Deeprock Salt 8150 | Tiefsteinsalz | Sel de Fonderoc | Sal de roca | Sal Rochafunda | Глубокоскальная соль |
| Preserved Holly 21213 | Konservierter Tannenzweig | Houx préservé | Acebo en conserva | Azevinho Seco | Сушеный остролист |
| Holly Preserver (obj 180715) | Tannenzweigkonservierer | Préservateur de houx | Conservante de acebo | Secadora de Azevinho | Сушилка для остролиста |
| Smokywood Satchel 21315 | Kokelwälder Ranzen | Sacoche Fumebois | Cartera de Bosquehumeante | Algibeira do Bosque Defumado | Сумка Пастбищ Дымного Леса |
| Pouch of Reindeer Dust 21211 | Beutel mit Rentierstaub | Bourse de poudre de renne | Faltriquera de polvo de reno | Bolsa de Pó de Rena | Мешочек пыли северного оленя |
| Cooking (SkillLine 185) | Kochkunst | Cuisine | Cocina | Culinária | Кулинария |
| Strange Snowman 13636 | Seltsamer Schneemensch | Etrange bonhomme de neige | Hombrenieve extraño | Boneco de Neve Estranho | Чудной снеговик |
| Abominable Greench 13602 | Der monströse Griesgram | L'abominable Grinche | Grinch el Abominable | O Abominável Greench | Омерзительный Гринч |
| Metzen the Reindeer 15664 | Metzen das Rentier | Metzen le Renne | Metzen el Alce | Metzen, a Rena | Метцен-северный олень |

NPC's van "Reason for the Season" (Goli Krumn 1365, King Magni 2784, Historian Karnik 2916, Furmund 9550, Sagorne
13417, Cairne 3057): zoals gemeten in de tooltip, zie de FWV_REASON_-regels per taal. Tikfouten blijven staan, want zo
toont de client het (ptBR "Caerne Casco Sangrento").

## esMX (alleen waar Mexico anders zegt; GEMETEN)
- Holiday Spices = "Especias festivas" (DB2), Sagorne = "Sagorne Zanca Cresta" (tooltip), quest 8827 = "Regalos del
  invierno" (tooltip). → FWV_TREATS, FWV_REASON_H, FWV_PRESENTS in `esMX.lua`.
- NIET gemeten: de andere NPC-namen in esMX. Wowhead heeft daar geen esMX-naam (geeft `[English]`), dus blijven de
  esES-namen staan. AFGELEID, niet bewezen, dat de esMX-client dezelfde naam toont.

## Nog open
- De NPC-naam in de pijlregel (`FWV_ARROW_FMT`, "Arrow set to %s") komt uit `pin.name` in de module en is nog Engels.
- Bijvangst (GEMETEN, Wowhead Forever-tooltip 19 dec): Metzen 15664 heeft spawns in zone 51 Searing Gorge
  (68.4-68.6, 34.4-34.6). ⚠️ De tooltip geeft maar ÉÉN zone per NPC, dus dit sluit Tanaris NIET uit (eerst te sterk
  gemeld, 19 dec gecorrigeerd). Uitgezocht 19 dec (mh-research-a): Wowhead Forever npc-pagina zegt "Searing Gorge (4)
  and Tanaris", plus gids en 6 andere bronnen. De tekst "Searing Gorge of Tanaris" klopt dus en blijft.
- Powderfuse Port (hotfix 18 dec): PX-238 Winter Wondervolt net buiten de haven, Riverglades 77.8,56.2 (één bron:
  warcrafttavern). Geen id. Nog niet ingebouwd.
- Wonderform Operator 15732: de tooltip geeft zone 1519 Stormwind (61.6,60.4 / 62,61.6 / 62.2,60.8 / 67.8,71.4 /
  67.8,71.6). Zelfde beperking: één zone.
