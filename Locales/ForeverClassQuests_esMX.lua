local _, ns = ...
--[[ Mexican-Spanish overlay for the Forever class-quest texts, 17 Nov 2026 (mh-writer). Only runs on an esMX client,
	after ForeverClassQuests_esES.lua, and overwrites just the lines whose game words (items, NPCs, monsters, places,
	spells, "calabozo" for dungeon …) the esMX client shows differently, measured in Blizzard data (wago DB2 esMX,
	Wowhead Forever esMX). Not reviewed by a native speaker. ]]
if not ns.IS_FOREVER or GetLocale() ~= "esMX" then
	return
end
local es = ns._mhLocales and ns._mhLocales.esES
if not es then
	return
end
for k, v in pairs({
	-- 29 Dec 2026: "Maestro de armas" on esMX, "Maestro armero" on esES (npc 11865 subtitle, Wowhead Forever per locale).
	FITEM_LEARN_FMT = "MH: aún no conoces %s. Apréndelo con un maestro de armas: %s, %s. /mh weapons te muestra el camino.",
	FITEM_LEARN_LEVEL_FMT = "MH: a partir del nivel %d puedes aprender %s con un maestro de armas: %s, %s.",
	-- 28 Dec 2026: loot roll (ForeverLootRoll.lua): esMX says "tiro" (GlobalStrings LOOT_ROLL_ROLLED_NEED, 1.60.1.71619).
	FROLL_SW = "Veredicto junto a un tiro por botín",
	FROLL_SW_DESC = "Cuando tu grupo tira por una pieza de equipo, una línea pequeña junto a la ventana del tiro dice cómo es frente a lo que llevas puesto: mejor, más o menos igual, no mejor, o nunca para tu clase. Es el mismo veredicto que en el tooltip del objeto. Si MH no puede juzgar un objeto, lo dice. MH nunca tira por ti. Desactivado: sin línea.",
	-- Measured: ItemSparse/SpellName/GlobalStrings esMX (1.60.1.70938) and Wowhead Forever tooltips with locale=esMX (=
	-- locale 11). Place names stay as esES here. (1 Dec 2026: for build 1.60.1.71139 wago DOES have AreaTable.esMX.csv,
	-- and it differs from esES in a few rows, e.g. 2278 "Fuerte de la Plaga"; the place names in this file were not
	-- re-checked against it yet — the 12 checked that day were equal to esES.) A name Wowhead shows [bracketed] in esMX
	-- is not measured: the esES name stays in the line.
	-- 2 Dec 2026, coverage round: Wound Poison = "Veneno hiriente" on esMX (SpellName 13218 esMX; esES "Envenenar
	-- herida"). The rest of the line is the esES text unchanged (its other names were not re-measured for esMX here).
	FWIW_POISONS_B = "Los pícaros aprenden Venenos con una misión de clase desde el nivel 20 (Alianza: La torre de Klaven, en Páramos de Poniente; Horda: La ayuda de Hinott). Los fabricas tú, con su propia habilidad Venenos e ingredientes de los vendedores de venenos. Un veneno en tu arma dura 30 minutos y tiene cargas, y cada golpe tiene una probabilidad: Veneno instantáneo 20% con 60 cargas, Veneno mortal 30% con 90 cargas (se acumula 5 veces). Veneno entorpecedor (20) hace que el enemigo se mueva un 50% más lento durante 12 segundos (30% de probabilidad). Veneno de aturdimiento mental (24) hace que el enemigo lance hechizos un 40% más lento durante 10 segundos (20% de probabilidad, 75 cargas), y Veneno hiriente (32) reduce la sanación que recibe el enemigo (30% de probabilidad, 90 cargas, se acumula 5 veces); los dos son sobre todo para JcJ. Un veneno por arma. Nuevo en Forever: más cargas que en Classic, y un veneno puede estar en la misma arma que una Piedra de afilar.",
	-- 1 Dec 2026, riding: quest "Aprendiendo a andar" (Wowhead Forever esMX; esES "Lecciones de monta"), Honored =
	-- "Honorable" (GlobalStrings FACTION_STANDING_LABEL6 esMX 71139; esES "Honrado").
	FCITY_SUB_RIDING = "Los instructores de equitación de tu bando, el más cercano primero. Cada raza tiene el suyo; el tuyo está marcado y te da la misión «Aprendiendo a andar» desde el nivel 40. Tu primera montura es gratis: después de esa misión, el vendedor de monturas que está al lado del instructor te da una misión para conseguirla (en la Isla Zephras, el instructor hace las dos cosas).",
	-- 1 Dec 2026, stable: "espacio" instead of esES "hueco" (same choice as ForeverHowToPlay_esMX.lua's hunter text).
	FCITY_SUB_STABLE = "Los maestros de establos de tu bando, el más cercano primero. Aquí dejas una mascota en el establo y compras espacios en el establo. ¿Quieres domesticar otro animal? Deja primero tu mascota en el establo (Retirar mascota no basta). Y deja un espacio libre: para aprender una habilidad de un animal salvaje, tu propia mascota espera en el establo mientras domesticas a ese animal.",
	-- 1 Dec 2026, pet trainer: Beast Training = "Adiestramiento de bestias" on esMX (esES "Doma de bestias"), same word as
	-- FWIW_PETTRICKS_B below.
	FCITY_SUB_PETTRAINER = "Los instructores de mascotas de tu bando, el más cercano primero. Aquí aprendes Bramido, Gran aguante, Armadura natural y las resistencias; luego se las enseñas a tu mascota con Adiestramiento de bestias (ella paga con sus puntos de entrenamiento). Aquí también puedes hacer que tu mascota olvide lo que aprendió: cuesta oro, y recuperas los puntos.",
	FDONOW_RIDE_SAVE_FMT = "En el nivel 40 puedes aprender a montar (%s).|nCuesta unos 100 de oro (90 en Honorable con la facción de tu raza): empieza a ahorrar ya.",
	FTRAIN_RIDE_FMT = "Montar (%s) en el nivel 40 cuesta unos 100 de oro (90 en Honorable con la facción de tu raza).",
	FDONOW_RIDE_FREEMOUNT = "Ya puedes montar.|nTu primera montura es gratis: antes de comprar una, habla con el vendedor de monturas que está al lado de tu instructor de equitación, que te da una misión para conseguirla (en la Isla Zephras, el instructor hace las dos cosas).",
	FDONOW_RIDE_FMT = "Aprende a montar: %s|ncon el instructor de equitación de tu raza en %s (misión «Aprendiendo a andar»).|nUnos 100 de oro, 90 en Honorable con la facción de tu raza.|nTu primera montura es gratis: el vendedor de monturas que está al lado del instructor te da una misión para conseguirla (en la Isla Zephras, el instructor hace las dos cosas).",
	FDONOW_RIDE_ANY_FMT = "Aprende a montar: %s|ncon un instructor de equitación.|nUnos 100 de oro, 90 en Honorable con la facción de tu raza.|nTu primera montura es gratis: el vendedor de monturas que está al lado del instructor te da una misión para conseguirla.",
	-- 1 Dec 2026, Paladin riding: Honorable (above), Charger = "destrero" and Bandarion Keep = "Fuerte de Bandarion"
	-- (esMX names, see FWIW_RIDING_K and FCQ_CHAIN_PA_KEEP in this file). SAVE_PALADIN/PALADIN_ONLY stay as esES.
	FDONOW_RIDE_PALADIN_FMT = "Tienes %s.|nPara otras monturas necesitas %s: después de tu misión de clase, mira en tu libro de hechizos.|n¿No está? Lord Grisillo Quiebrasombras en Ciudad de Ventormenta o Danitha Morr en el Fuerte de Bandarion te lo da gratis (Blizzard, 18 de dic.).",
	FDONOW_RIDE_PALADIN_CHARGER_FMT = "Tienes %s, pero todavía no sabes montar.|nDesde el 25 de nov. la misión del destrero enseña Oficial jinete (Blizzard).|n¿La hiciste antes? Lord Grisillo Quiebrasombras en Ciudad de Ventormenta o Danitha Morr en el Fuerte de Bandarion te lo enseña gratis.",
	-- 23 Nov 2026, QuestieDB switch: dungeon = "calabozo" on esMX (esES: "mazmorra"), same measurement as this file's header.
	SET_FOREVER_QDB_DESC = "WoW Forever: cuando el addon QuestieDB está instalado y activado, MH lo lee mientras juegas, solo donde MH no tiene un lugar propio: a quién entregar una misión terminada (con \"Muéstrame el camino\"), y quién da las misiones en la lista de misiones de calabozo. Esas líneas dicen (QuestieDB). MH no incluye nada de sus datos. /mh questiedb muestra lo que encuentra.",
	-- 28 Nov 2026: Craftsman's Writs. esMX: the Sealed Writs are "Libranza … lacrada" and the Coin Pouch "Bolsa de
	-- monedas" (DB2 ItemSparse 262888-262890 / 284584, esMX vs esES, 1.60.1.71139).
	FWRIT_WHAT = "MH: una Libranza del artesano es un encargo de un cliente: fabricas el objeto, se lo llevas y recibes reputación y una Bolsa de monedas. Las libranzas salen de las Libranzas lacradas, que caen por todo Azeroth. Puedes hacer cada libranza solo una vez, y no necesitas la profesión tú mismo.",
	FWRIT_FIND_NONE = "No llevas ninguna libranza: las Libranzas lacradas caen por todo Azeroth.",
	-- 12 Dec 2026, FAQ tab question 12 (Forever only): the crate as esMX names it (FWIW_CRATES_T below, made singular).
	-- The other two names are the esES ones, as in this file's FWIW lines.
	FAQ_Q12 = "¿Qué es una Libranza del artesano, un Cajón arrebatado o un Punto de legado?",
	-- 28 Nov 2026: "What is what" page, only the keys whose game words differ on esMX (DB2 esMX wowf 1.60.1.71139,
	-- Wowhead Forever esMX): Libranza … lacrada, Bolsa de monedas, Favor del mercader, Cajón arrebatado, Etiqueta de envío,
	-- Admisión de suministros, Logística y suministros de Durotar, Hoguera …, Legado, Inventiva, Regateo, Diplomático,
	-- Analizar pergamino, El Despedazador, Zancaalta, calabozo.
	FWIW_WRITS_B = "Una libranza es un encargo: fabrica (o compra) el objeto que pide y llévalo, con la libranza, al cliente. No necesitas la profesión tú mismo, y puedes hacer cada libranza distinta solo una vez. Da reputación con el grupo comercial de tu bando (175, 225 o 300) y una Bolsa de monedas, pero no Favor del mercader. Las libranzas salen de las libranzas lacradas (Libranza de oficial lacrada, Libranza de experto lacrada, Libranza de fabricante lacrada, nivel 10), que caen de monstruos, más a menudo de cofres del tesoro, y también en calabozos; abre una para recibir una libranza al azar de ese rango. La libranza en sí pide nivel 10 (oficial), 20 (experto) o 35 (fabricante).",
	FWIW_WRITS_B_SF = "Una libranza es un encargo: fabrica el objeto que pide y llévalo, con la libranza, al cliente. Puedes hacer cada libranza distinta solo una vez. Da reputación con el grupo comercial de tu bando (175, 225 o 300) y una Bolsa de monedas, pero no Favor del mercader. Las libranzas salen de las libranzas lacradas (Libranza de oficial lacrada, Libranza de experto lacrada, Libranza de fabricante lacrada, nivel 10), que caen de monstruos, más a menudo de cofres del tesoro, y también en calabozos; abre una para recibir una libranza al azar de ese rango. La libranza en sí pide nivel 10 (oficial), 20 (experto) o 35 (fabricante).",
	FWIW_WRITS_K = "libranza, libranzas, libranza del artesano, libranza lacrada, oficial, experto, fabricante, bolsa de monedas, encargo, cliente, writ",
	FWIW_CRATES_T = "Cajones arrebatados",
	FWIW_CRATES_B = "Un Cajón arrebatado (desde el nivel 10) cae de monstruos y de cofres, o lo compras en la Casa de subastas. Lee su etiqueta para ver qué lleva dentro, y llénalo con un lote de la lista. Lleva el cajón sellado a la Admisión de suministros del centro comercial de tu bando (Alianza: Marcy Baker, Montañas Crestagrana; Horda: Dokimi, El Cruce, Los Baldíos) a cambio de Favor del mercader: de 5 a 20 por un cajón blanco, de 10 a 40 por uno verde. Tu primer cajón lleno da también una Etiqueta de envío: su misión da una sola vez 50 de Favor del mercader y 2000 de reputación, y el cajón te lo quedas.",
	FWIW_CRATES_B_SF = "Un Cajón arrebatado (desde el nivel 10) cae de monstruos y de cofres. Lee su etiqueta para ver qué lleva dentro, y llénalo con un lote de la lista. Lleva el cajón sellado a la Admisión de suministros del centro comercial de tu bando (Alianza: Marcy Baker, Montañas Crestagrana; Horda: Dokimi, El Cruce, Los Baldíos) a cambio de Favor del mercader: de 5 a 20 por un cajón blanco, de 10 a 40 por uno verde. Tu primer cajón lleno da también una Etiqueta de envío: su misión da una sola vez 50 de Favor del mercader y 2000 de reputación, y el cajón te lo quedas.",
	FWIW_CRATES_K = "cajón, cajones, cajón arrebatado, cajón sellado, etiqueta de envío, etiqueta, lote, admisión de suministros, marcy baker, dokimi, favor del mercader, waylaid crate",
	FWIW_FAVOR_T = "Favor del mercader",
	FWIW_FAVOR_B = "El Favor del mercader es una moneda (un tipo de ficha) de los dos grupos comerciales, sin máximo. Lo consigues con Cajones arrebatados llenos, y una sola vez con tres misiones del centro comercial: 50 con la de la Etiqueta de envío, y luego 25 y 30 con las dos siguientes. Una libranza no da ninguno. Gástalo con el grupo comercial de tu bando: sobre todo recetas de profesiones (de 30 a 360), y por ejemplo las Riendas del kodo de carga, una montura (6000, Exaltado = el rango de reputación más alto, nivel 60).",
	FWIW_FAVOR_K = "favor, favor del mercader, moneda, ficha, receta, recetas, kodo de carga, kodo, montura, merchant's favor",
	FWIW_TRADE_B = "Forever tiene dos grupos comerciales nuevos: la Autoridad Comercial de Azeroth (Alianza) y Logística y suministros de Durotar (Horda). Su centro comercial está en Tres Caminos, en las Montañas Crestagrana, para la Alianza, y en El Cruce, en Los Baldíos, para la Horda. Ganas reputación (cuánto te aprecia un grupo) con las libranzas y la misión de la Etiqueta de envío. Un rango más alto abre más recetas y objetos.",
	FWIW_TRADE_K = "grupo comercial, facción, reputación, autoridad comercial de azeroth, logística y suministros de durotar, centro comercial, tres caminos, el cruce, montañas crestagrana, los baldíos, trade hub",
	FWIW_POUCH_T = "Bolsa de monedas",
	FWIW_POUCH_B = "Una Bolsa de monedas es una bolsita que recibes como recompensa de una libranza. Haz clic derecho para abrirla: dentro hay dinero.",
	FWIW_POUCH_K = "bolsa, bolsa de monedas, dinero, oro, recompensa, coin pouch",
	FWIW_LEGACY_B = "Los Puntos de legado son de toda tu cuenta: cada uno de los 65 Desafíos de legado da 1 punto (las profesiones de recolección, Cocina, Primeros auxilios y Pesca no dan ninguno). El botón Legado (tecla Y) se abre cuando tu primer personaje llega al nivel 25. Cada personaje gasta sus propios puntos, por ahora hasta 16, en tres árboles (Profesiones, Aventura, Inventiva); en un árbol, se abre una fila nueva tras 5 y tras 10 puntos gastados. Los olvidas con tu instructor de clase.",
	FWIW_LEGACY_B_HCNOTE = "En el modo Extremo no puedes usar los Puntos de legado que ganaste en otros reinos.",
	FWIW_LEGACY_K = "legado, puntos de legado, desafío, desafíos de legado, ventaja, ventajas, árbol, profesiones, aventura, inventiva, legacy",
	FWIW_CAMP_T = "Campamento",
	FWIW_CAMP_B = "El campamento empieza con la misión The Great Outdoors en tu zona de inicio: siéntate junto al fuego hasta recibir Descanso mejorado. El fuego se hace con Cocina: Hoguera básica (Cocina 1, lugar para 3 elementos de campamento), Hoguera de oficial (Cocina 90, 5) o Hoguera de experto (Cocina 220, 10; la aprendes a 200). Un elemento de campamento se fabrica con otra profesión, por ejemplo una Rueda de afilar con Herrería, un Pozo de maná con Alquimia, o con Encantamiento un Laúd encantado (habilidad 20), un Recuperador arcano (140) o una Forja arcana (300). Siéntate 1 minuto junto al fuego (o fabrica algo ahí) para el beneficio (un efecto bueno sobre ti) Beneficios de campamento: 1 hora, una mejora por elemento; descansar junto a una Tienda de campamento da PE de descanso extra, una vez por hora.",
	FWIW_CAMP_K = "campamento, acampar, hoguera, fuego, elemento de campamento, beneficios de campamento, descanso mejorado, tienda de campamento, cocina, hoguera básica, camping",
	FWIW_TALENTED_B = "Las ventajas son pequeños beneficios que compras con Puntos de legado, por ejemplo Bien descansado (más PE de descanso), Regateo (más barato con los vendedores), Diplomático (más reputación) y Ahorro de componentes. Talentoso es una ventaja del árbol Aventura con 5 rangos: cada rango te da tu primer punto de talento un nivel antes (9, 8, 7, 6, 5 en vez de 10). Nunca tienes más de 51 puntos en total: los tienes antes, no más.",
	FWIW_TALENTED_K = "talentoso, ventaja, ventajas, bien descansado, regateo, diplomático, ahorro de componentes, punto de talento, legado, talented",
	FWIW_COMP_B = "Comprensión es una habilidad propia del mago (desde el nivel 6). Con el hechizo Analizar pergamino (del instructor, nivel 6) descifras pergaminos sin traducir; cuanto más alta tu Comprensión, más fuertes los pergaminos. Estudiar, en una biblioteca (Ciudad de Ventormenta, Entrañas), cuesta una Pluma ligera, tiene 1 hora de reutilización (la espera antes de poder volver a usarlo) y da un lote de pergaminos.",
	FWIW_COMP_K = "comprensión, analizar pergamino, pergamino, pergaminos, estudiar, biblioteca, pluma ligera, mago, comprehension",
	FWIW_PETS_B = "Desde el nivel 10, un cazador consigue una mascota con la misión de clase (Domesticar bestia); solo domesticas animales de tu nivel o menos. Una mascota feliz hace un 125% de daño, una descontenta un 75%: aliméntala fuera de combate para que siga feliz, y si pasa mucho tiempo descontenta, se va (un felino come carne y pescado, un lobo carne, un oso o un jabalí casi todo). La lealtad crece en seis pasos, y más lealtad da más puntos de entrenamiento.|nLlevas una mascota contigo, y además 2 lugares en el establo con un Maestro de establos (por ejemplo en Poblado Pezuña de Sangre o en Cima del Trueno); antes de domesticar un animal nuevo, deja tu mascota en el establo (Retirar mascota no basta). La mejor mascota para subir de nivel es un felino (tiene Zarpa), como El Despedazador (un felino raro, nivel 10) o un Merodeador de las estepas (felino, nivel 9) en Mulgore; oso, raptor, carroñero, ave rapaz, cangrejo y escórpido también tienen Zarpa, lobo, jabalí y zancaalta no.",
	FWIW_PETS_K = "mascota, mascotas, cazador, domesticar, domesticar bestia, felicidad, feliz, descontento, alimentar, alimentar mascota, lealtad, puntos de entrenamiento, establo, maestro de establos, zarpa, felino, el despedazador, merodeador de las estepas, mulgore, pet",
	-- 29 Nov 2026: the 15 newer "What is what" topics, only where esMX says a game word differently (DB2 esMX wowf
	-- 1.60.1.71139, Wowhead Forever esMX): Intelecto, Maestro de armas, SKILL_RANK_UP, Adverso/Honorable/Venerado,
	-- Diplomático, Abalorio, calabozo, Vale de la Luna Negra, Caja de almacenamiento, Real de Minahonda deslustrado,
	-- Provocar, Rey de los Gordok, Raro de élite, Curar envenenamiento, Eliminar maldición (inferior), Limpiar, Reparar
	-- todos los objetos, Volador frecuente, Herboristería, Desuello, Disparo automático, Picadura de serpiente, Disparo
	-- Arcano. FWIW_POISONS_* has no such word and stays as esES.
	FWIW_STATS_B = "Los atributos hacen más fuerte a tu personaje. El Aguante da salud (1 punto = 15 de salud; los primeros 20 puntos dan solo 1 cada uno); el Intelecto da maná (1 punto = 15 de maná) y golpes críticos con hechizos; el Espíritu te devuelve la salud más rápido fuera de combate, y el maná más rápido mientras no lanzas hechizos (el maná del Espíritu se para 5 segundos después de gastar maná). La Fuerza da poder de ataque cuerpo a cuerpo (y bloqueo a las clases con escudo); la Agilidad da golpes críticos para los ataques, esquiva y armadura, y poder de ataque a distancia (también cuerpo a cuerpo para el pícaro, el cazador y un druida en Forma felina). 14 de poder de ataque = 1 de daño por segundo más. Un golpe crítico cuerpo a cuerpo hace el doble de daño, un hechizo o una sanación crítica es un 50% más fuerte. La armadura reduce el daño físico; cuánto depende del nivel del atacante.",
	FWIW_STATS_K = "atributos, fuerza, agilidad, aguante, intelecto, espíritu, poder de ataque, crítico, golpe crítico, armadura, esquiva, esquivado, bloqueo, salud, maná, stats",
	FWIW_WEAPONSKILL_T = "Habilidad con armas y maestros de armas",
	FWIW_WEAPONSKILL_B = "Cada tipo de arma tiene su propia habilidad: cuanto más alta, más a menudo aciertas. Sube cuando usas esa arma (el mensaje \"Tu habilidad en … ha subido a …\"), y el Intelecto la hace subir más rápido. Un tipo de arma nuevo lo aprendes con un Maestro de armas: hay 8 en las capitales, cada uno enseña unos pocos tipos; cada tipo cuesta algo de dinero (Armas de asta desde el nivel 20). Los sacerdotes, los magos y los brujos ya saben usar Varitas: para eso no necesitan un Maestro de armas.",
	FWIW_WEAPONSKILL_K = "habilidad con armas, habilidad, maestro de armas, arma, armas, aprender, armas de asta, varita, varitas, acertar, weapon skill",
	FWIW_REPUTATION_B = "La reputación es cuánto te aprecia un grupo, en ocho rangos: Odiado, Hostil, Adverso, Neutral, Amistoso, Honorable, Venerado y Exaltado. La consigues con misiones, monstruos y entregando objetos, distinto para cada grupo. Un rango más alto abre objetos y recetas, y desde Honorable los vendedores de ese grupo te hacen un 10% de descuento. Hacen falta 3000 puntos para subir a Amistoso, luego 6000 hasta Honorable, 12000 hasta Venerado y 21000 hasta Exaltado. La ventaja de legado Diplomático da +10% de reputación, y Exaltado con un grupo de campo de batalla da 1 Punto de legado.",
	FWIW_REPUTATION_K = "reputación, facción, rango, odiado, hostil, adverso, neutral, amistoso, honorable, venerado, exaltado, descuento, diplomático, reputation",
	FWIW_PVP_B = "El JcJ tiene dos monedas. Con los Puntos de honor (25000 como máximo) compras equipo de JcJ; los Puntos de rango deciden tu rango de JcJ (del 1 al 14). Los Puntos de rango se consiguen en campos de batalla y con tareas en Gadgetzan, y tu rango tiene un límite semanal: cada semana puedes subir un poco más. Cada rango abre recompensas (un tabardo, un abalorio, monturas en el rango 11, armas en el rango 14), que compras en la Sala de los Campeones (Ciudad de Ventormenta) o la Sala de las Leyendas (Orgrimmar).|nLos campos de batalla son Garganta Grito de Guerra, Cuenca de Arathi, Valle de Alterac y las nuevas Islas Lanza Negra. Llamamiento a las armas en el calendario es el campo de batalla de la semana: ahí consigues más Puntos de honor y de rango. Tres tareas por temporada dan un Punto de legado.",
	FWIW_PVP_K = "jcj, honor, puntos de honor, rango, puntos de rango, campo de batalla, campos de batalla, garganta grito de guerra, cuenca de arathi, valle de alterac, islas lanza negra, llamamiento a las armas, calendario, sala de los campeones, sala de las leyendas, gadgetzan, tabardo, abalorio, pvp",
	FWIW_RAIDS_B = "Las primeras bandas abrieron el 9 de diciembre: una para 10 jugadores, otra para 20 y la Guarida de Onyxia para 40 (necesitas el Amuleto Pirodraco). Todas las bandas se reinician una vez por semana a una hora fija: Norteamérica y Latinoamérica los martes a las 7:00 PST, Europa los miércoles a las 5:00 CET, Corea los jueves a las 8:00 KST, Taiwán los jueves a las 7:00 CST. Cuando tu grupo mata a un jefe, quedas ligado a esa banda hasta el reinicio; Midnight Helper muestra el contador del juego. Los calabozos no tienen bloqueo semanal, pero puedes entrar como mucho 5 veces por hora en el mismo calabozo.",
	FWIW_RAIDS_K = "banda, bandas, bloqueo, bloqueado, reinicio, semanal, onyxia, guarida de onyxia, amuleto pirodraco, calabozo, 5 por hora, raid, lockout",
	FWIW_COINS_B = "El Vale de la Luna Negra es una moneda (ya no es un objeto). Los consigues en la Feria de la Luna Negra entregando objetos (de 1 a 20 vales cada vez). La Feria viene una semana cada mes, por turnos en Villadorada (Bosque de Elwynn) y en Cima del Trueno (Mulgore); entre los premios están la Caja de almacenamiento de la Luna Negra (50) y el Amuleto o el Orbe de la Luna Negra (1200). El Real de Minahonda deslustrado (165 como máximo) cae de los jefes de los calabozos del final del juego; con él compras equipo a Pix Xizzix en Bahía del Botín (la mayoría de las piezas cuestan de 50 a 125).",
	FWIW_COINS_K = "luna negra, feria de la luna negra, vale de la luna negra, vale, vales, villadorada, cima del trueno, real de minahonda deslustrado, real, reales, pix xizzix, bahía del botín, moneda, darkmoon",
	FWIW_DUNGEONWORDS_B = "La amenaza (también llamada agro) es cuánto quiere atacarte un enemigo: ataca a quien tiene más amenaza, y el tanque quiere tener la mayor. Una provocación obliga al enemigo a atacarte: Provocar (guerrero, 10, en Actitud defensiva) y Bramido (druida, 10, en Forma de oso), los dos con 8 segundos de reutilización. Interrumpir corta un hechizo del enemigo: Patada (pícaro, 12), Azote de escudo (guerrero, 12), Zurrar (guerrero, 38), Choque de tierra (chamán, 4) y Contrahechizo (mago, 24). Los jugadores también dicen pull para empezar un combate (atraer a los enemigos hacia ti), y trash para los enemigos normales entre los jefes.",
	FWIW_DUNGEONWORDS_K = "amenaza, agro, aggro, tanque, provocar, bramido, interrumpir, patada, azote de escudo, zurrar, choque de tierra, contrahechizo, pull, trash, calabozo, grupo, threat, taunt",
	FWIW_TRIBUTE_B = "Un recorrido de tributo es una forma de hacer La Masacre, ala norte: solo matas al Rey Gordok y dejas vivos a sus guardias. Entonces te conviertes en Rey de los Gordok y aparece el cofre Tributo a Gordok. Cada guardia que dejaste vivo da un beneficio de 2 horas, distinto en Forever que en Classic: Guardia Mol'dar +15% de Aguante, Guardia Fengus +200 de poder de ataque y de daño y sanación con hechizos, Guardia Slip'kik 3% de golpe crítico con todo. Estos beneficios no funcionan en una banda.",
	FWIW_TRIBUTE_K = "tributo, recorrido de tributo, la masacre, ala norte, rey gordok, rey de los gordok, tributo a gordok, mol'dar, fengus, slip'kik, guardia, beneficio, cofre, tribute",
	FWIW_ELITE_T = "Élite y raro de élite",
	FWIW_ELITE_B = "Los élites son mucho más fuertes que los monstruos normales, pero dan más PE; los reconoces por el dragón dorado alrededor de su retrato. Es mejor ir con un grupo. Un raro de élite es una criatura especial y rara que puede dar un botín valioso.",
	FWIW_ELITE_K = "élite, élites, raro, raro de élite, dragón dorado, dragón, retrato, grupo, botín, elite, rare",
	FWIW_DISPEL_B = "Hay cuatro tipos de efectos que puedes disipar (quitar): Magia, Maldición, Enfermedad y Veneno. Sacerdote: Disipar magia (18), Curar enfermedad (14). Paladín: Purificar (8, enfermedad y veneno), Limpiar (42, también magia). Druida: Curar envenenamiento (14), Eliminar maldición (24). Mago: Eliminar maldición inferior (18). Chamán: Curar envenenamiento (16), Curar enfermedad (22), Purgar (12, quita magia a un enemigo). Brujo: Devorar magia del Manáfago. Los guerreros, pícaros y cazadores no tienen. En Forever, los hechizos contra maldiciones también quitan las maldiciones del brujo que allí tienen otro nombre.",
	FWIW_DISPEL_K = "disipar, quitar, disipar magia, magia, maldición, enfermedad, veneno, curar enfermedad, curar envenenamiento, purificar, limpiar, eliminar maldición, eliminar maldición inferior, purgar, devorar magia, manáfago, dispel",
	FWIW_DURABILITY_B = "Tu equipo se gasta (Durabilidad x / y). Cuando está baja, aparece una figura amarilla junto al minimapa; a 0 el objeto está roto (rojo) y no hace nada hasta que lo repares. Morir cuesta durabilidad, y desde el nivel 11 volver con el Ángel de la Resurrección cuesta un 25% extra en todo, también en tus bolsas. Repara con un vendedor que repara (Reparar todos los objetos). La ventaja de legado Refuerzo hace que pierdas menos (8, 16, 24, 32 o 40%, según el rango).",
	FREP_HOW_BG_HC = "No es posible en el modo Extremo: allí los campos de batalla están cerrados.",
	FWIW_PVP_B_HCNOTE = "En el modo Extremo los campos de batalla están cerrados. El JcJ solo se activa si escribes /pvp o atacas a un PNJ de la otra facción, así que mantente lejos de sus ciudades. Lo que se dice abajo sobre campos de batalla es para los demás reinos.",
	FWIW_RAIDS_B_HCNOTE = "En el modo Extremo, por debajo del nivel 60, solo puedes volver a entrar en el mismo calabozo tras al menos 24 horas, así que las 5 veces por hora de abajo no valen para ti. Con nivel 60 no puedes entrar en un calabozo de nivel inferior con jugadores de menos de 60.",
	FWIW_DURABILITY_B_HCNOTE = "En el modo Extremo la muerte es definitiva: lo que se dice abajo sobre morir es solo para los demás reinos.",
	FWIW_REAGENTS_B_HCNOTE = "En el modo Extremo no necesitas Ankh ni semillas para Renacer: allí esos hechizos no traen de vuelta a nadie. Lo que se dice abajo sobre eso es para los demás reinos.",
	FWIW_SICK_B_HC = "En el modo Extremo la muerte es definitiva: ningún hechizo ni facultad te trae de vuelta, tampoco Reencarnación ni una Piedra de alma. Sigues en el mundo como espíritu: todavía puedes hablar y ceder tu hermandad. Puedes trasladar el personaje a otro tipo de reino, pero no volver.",
	FWIW_SICK_T_HC = "Morir en el modo Extremo",
	FWIW_DURABILITY_K = "durabilidad, reparar, reparar todos los objetos, roto, rojo, amarillo, equipo, gastado, muerte, ángel de la resurrección, refuerzo, vendedor, durability",
	FWIW_TRAVEL_B = "Tu Piedra de hogar te lleva a tu posada de hogar: 10 segundos de lanzamiento, 1 hora de reutilización. Habla con un tabernero para hacer de otra posada tu hogar; una posada es también un lugar de descanso para los PE de descanso. Un maestro de vuelo te lleva volando a otros maestros de vuelo con los que ya has hablado, así que ve allí tú primero. La ventaja de legado Volador frecuente hace volar un 50% más barato y un 20% más rápido.",
	FWIW_TRAVEL_K = "piedra de hogar, hogar, posada, tabernero, maestro de vuelo, ruta de vuelo, volar, volador frecuente, viajar, descanso, hearthstone",
	FWIW_TOOLS_B = "En Forever algunas profesiones aún necesitan una herramienta en tus bolsas: un Pico de minero para Minería, un Cuchillo para desollar para Desuello y un Martillo de herrero para Herrería; para Pesca te equipas una Caña de pescar. Herboristería no necesita nada, y algunos objetos también cuentan (por ejemplo la Navaja gnómica). Cada receta tiene un color: naranja da siempre un punto de habilidad, amarillo y verde a veces, gris nunca. La ventaja de legado Horas extra da +10% de probabilidad de un punto.",
	FWIW_TOOLS_K = "herramienta, herramientas, pico de minero, cuchillo para desollar, martillo de herrero, caña de pescar, navaja gnómica, herboristería, desuello, punto de habilidad, receta, color, naranja, amarillo, verde, gris, horas extra, tools",
	FWIW_AUTOATTACK_T = "Atacar, Disparar y Disparo automático",
	FWIW_AUTOATTACK_B = "Atacar es el ataque automático normal con tu arma. Disparar es el ataque con varita de los sacerdotes, magos y brujos: 30 metros, y sigue disparando hasta que paras. Disparo automático es solo para cazadores, con arco, arma de fuego o ballesta, de 8 a 35 metros; empieza solo cuando usas Picadura de serpiente o Disparo Arcano.",
	FWIW_AUTOATTACK_K = "atacar, ataque automático, disparar, varita, disparo automático, cazador, arco, arma de fuego, ballesta, picadura de serpiente, disparo arcano, auto attack, auto shot",
	-- 29 Nov 2026: the 3 hunter-pet topics, where esMX says a game word differently (SpellName/CreatureFamily/AreaTable
	-- esMX wowf 1.60.1.71139, Wowhead Forever esMX): Adiestramiento de bestias, Carrerilla, Agazapar, En picado, Baile del
	-- timador, Zancaalta, El Despedazador, Garrascarcha, Colmillo fantasmal, Chillanoches, Matriarca pelofirme, Criniebla,
	-- Isla Zephras, calabozo. Ta'shkal is [bracketed] in esMX: left out, as in esES.
	FWIW_PETTRICKS_B = "Primero aprendes tú una técnica y luego se la enseñas a tu mascota con Adiestramiento de bestias (en tu libro de hechizos, en la pestaña General). Cada técnica cuesta puntos de entrenamiento a tu mascota (Bramido es gratis); consigue más cuando suben su lealtad y su nivel. El Instructor de mascotas vende Bramido, Gran aguante, Armadura natural y las resistencias. Horda: Harruk en Cerrotajo, Reban Corredor en Poblado Pezuña de Sangre, Xao'tsu en Orgrimmar y Hesuwa Tronacuerno en Cima del Trueno. Alianza: Isaac Chan en Villadorada, Peria Lamenur en Kharanos, Keldas en Dolanaar, Karrina Mekenda en Ciudad de Ventormenta, Belia Tronagranito en Forjaz y Silvaria en Darnassus. Cielonatos: Quel'dora Ventarrápido en la Isla Zephras. Buscar (Instructor de mascotas) muestra el más cercano. Mordedura, Zarpa, Carrerilla, Agazapar y la técnica propia de una familia vienen de bestias salvajes: deja tu mascota en el establo, domestica una bestia que conozca esa técnica en ese rango, lucha con ella hasta que el chat diga que la has aprendido, recupera tu mascota y enséñasela con Adiestramiento de bestias (según las guías, Mordedura rango 2 viene de un Lobo alfa de pradera en Mulgore). Con el Instructor de mascotas, tu mascota puede olvidar sus técnicas: cuesta oro, y recuperas los puntos de entrenamiento.",
	FWIW_PETTRICKS_K = "mascota, mascotas, técnica, técnicas, entrenar, enseñar, adiestramiento de bestias, puntos de entrenamiento, lealtad, instructor de mascotas, harruk, cerrotajo, reban corredor, poblado pezuña de sangre, xao'tsu, orgrimmar, hesuwa tronacuerno, cima del trueno, isaac chan, villadorada, peria lamenur, kharanos, keldas, dolanaar, karrina mekenda, ventormenta, belia tronagranito, forjaz, silvaria, darnassus, quel'dora ventarrápido, isla zephras, bramido, gran aguante, armadura natural, resistencia, mordedura, zarpa, carrerilla, agazapar, rango, olvidar, lobo alfa de pradera, establo, pet",
	FWIW_PETBEST_B = "Cada familia puede aprender Mordedura o Zarpa, Carrerilla o En picado, y una técnica propia: Acechar para el felino, Flagelo para el oso (golpea a 3 enemigos), Aullido furioso para el lobo, Telaraña para la araña y Baile del timador para el zorro, que es nuevo. La velocidad de ataque de una mascota (Ataque más rápido) viene con la bestia que domesticas; ningún instructor la vende. Las guías aconsejan un felino para hacer daño mientras subes de nivel, y un oso (Flagelo) si atraes a más enemigos a la vez; para los calabozos, un felino o un raptor. Una mascota rápida retrasa más a menudo los hechizos de un enemigo, sobre todo en JcJ.",
	FWIW_PETBEST_K = "mejor mascota, mascota, familia, familias, mordedura, zarpa, carrerilla, en picado, acechar, flagelo, aullido furioso, telaraña, baile del timador, zorro, felino, oso, lobo, araña, raptor, velocidad de ataque, ataque más rápido, subir de nivel, calabozo, jcj, pvp, pet",
	FWIW_PETRARE_B = "Algunas bestias raras son una mascota especial. Horda: El Despedazador (felino, 10, ataca cada 1,2 segundos) y Mazzranache (zancaalta, 9) en Mulgore, Shal'ma (felino, 9) y Despellejador de la Muerte (escórpido, 11) en Durotar, y Garrascarcha (lobo, 12) en Claros de Tirisfal. Alianza: Colmillo fantasmal (felino, 10) en Dun Morogh, Chillanoches (ave rapaz, 10) en Teldrassil y Matriarca pelofirme (oso, 10) en el Bosque de Elwynn. Criniebla (oso, 13), en la Isla Zephras, ya conoce Flagelo, pero puede derribarte mientras lo domesticas; según las guías, otras razas llegan allí en dirigible. Para más adelante, dos felinos: Diente partido (Tierras Inhóspitas) y Rak'shiri (Cuna del Invierno).",
	FWIW_PETRARE_K = "raro, raros, domesticar, domesticar bestia, mascota especial, el despedazador, mazzranache, shal'ma, despellejador de la muerte, garrascarcha, colmillo fantasmal, chillanoches, matriarca pelofirme, criniebla, isla zephras, dirigible, diente partido, rak'shiri, mulgore, durotar, claros de tirisfal, dun morogh, teldrassil, bosque de elwynn, tierras inhóspitas, cuna del invierno, rare",
	-- 1 Dec 2026: the 7 beginner topics, only where esMX says a game word differently (wowf 1.60.1.71139): calabozo;
	-- 36107 "SMS Protect" and "espacios" (esES "Alertas de móvil", "ranuras"); SkillLine 293/413 "Malla de placas"/"Malla"
	-- (esES "Armadura de placas"/"Mallas"); ItemSparse 211527 "Bolsa de dormir acogedora"; quest 79192 "Tesoros rocosos"
	-- and 97170 "Aprendiendo a andar" (Wowhead Forever esMX); FACTION_STANDING_LABEL6 "Honorable"; SpellName 5784
	-- "Corcel vil", 23161 "Corcel nefasto" (esES uses "corcel nefasto" for 5784!), 13819 "caballo de guerra", 23214
	-- "destrero". FWIW_FIRSTAID_* has no such word and stays as esES.
	-- 2 Dec 2026 (review round B T6): Flash Powder 5140 is "Pólvora cegadora" on esMX ("Partículas cegadoras" there is
	-- Blinding Powder 5530; ItemSparse esMX 71139, GEMETEN by the review). Rest as esES.
	FWIW_REAGENTS_B = "Algunos hechizos de clase gastan un componente (un objeto que un hechizo consume) de tienda, por ejemplo una Runa de teletransporte para el mago, un Ankh para el chamán, Pólvora cegadora para el pícaro o Semillas de arce para el druida. Los brujos usan Fragmentos de alma. Con la ventaja de legado Ahorro de componentes, los hechizos de clase ya no necesitan componentes de tienda; pero algunos jugadores cuentan que Reencarnación seguía pidiendo un Ankh, así que lleva uno encima. Los cazadores disparan flechas (arco o ballesta) o balas (arma de fuego) desde la ranura de munición; un carcaj (flechas) o una bolsa de munición (balas) es una bolsa que además te hace disparar más rápido (el carcaj con arco o ballesta, la bolsa de munición con arma de fuego).",
	FWIW_GROUPFIND_B = "Forever no tiene un buscador automático de calabozos: nadie forma el grupo por ti y nadie te teletransporta. En su lugar hay una lista: Buscar grupo. La abres con la tecla I (según las guías, también con el icono del ojo). Apúntate tú o apunta a tu grupo en la lista, o mírala y susurra o invita a jugadores. Luego ve a pie hasta el calabozo: las rocas de encuentro no invocan a nadie. Solo un brujo puede invocar, con Ritual de invocación y dos ayudantes.",
	FWIW_GROUPFIND_K = "grupo, encontrar grupo, buscar grupo, lfg, looking for group, group finder, dungeon finder, roca de encuentro, invocar, ritual de invocación, ojo, calabozo",
	FWIW_COLORS_B = "El color de una misión o del nivel de un monstruo muestra lo difícil que es para ti: gris (demasiado fácil), verde (fácil), amarillo (más o menos tu nivel), naranja (difícil), rojo (muy difícil). Los monstruos grises no dan PE. Dónde empieza el gris en Forever no se ha publicado: las guías dicen 5 niveles por debajo de ti, o más con la fórmula antigua. Un dragón dorado alrededor de un retrato significa un élite. Un nombre gris encima de un monstruo significa que otro lo golpeó primero: no recibes ni PE ni botín de él. En un calabozo nadie recibe PE si un miembro del grupo está más de 12 niveles por encima de los monstruos.",
	FWIW_COLORS_K = "color, colores, nivel, gris, verde, amarillo, naranja, rojo, pe, experiencia, marcado, élite, calabozo, colour",
	FWIW_BAGS_B = "Tu mochila tiene 16 espacios. Con el Authenticator de Battle.net y SMS Protect en tu cuenta, obtienes 4 más. Al lado hay 4 huecos para bolsas y un espacio de Bolsa de componentes: ahí solo van bolsas de componentes (según las guías, las bolsas de almas también caben; los carcajes no). Los vendedores de objetos generales venden bolsas de 6, 8, 10 y 12 espacios (las de 12 solo en las capitales). En la Casa de subastas suelen ser más baratas, y los sastres las fabrican.",
	FCITY_SUB_AUCTION_SF = "Autosuficiente: no puedes usar la casa de subastas. Las casas de subastas de tu bando y las neutrales. La más cercana primero.",
	FWIW_BAGS_B_SF = "Tu mochila tiene 16 espacios. Con el Authenticator de Battle.net y SMS Protect en tu cuenta, obtienes 4 más. Al lado hay 4 huecos para bolsas y un espacio de Bolsa de componentes: ahí solo van bolsas de componentes (según las guías, las bolsas de almas también caben; los carcajes no). Los vendedores de objetos generales venden bolsas de 6, 8, 10 y 12 espacios (las de 12 solo en las capitales). Con Sastrería puedes fabricarlas por tu cuenta.",
	FWIW_BAGS_K = "bolsa, bolsas, mochila, espacios, authenticator, sms protect, sms, bolsa de componentes, bolsa de almas, carcaj, vendedor, casa de subastas, sastrería, bag",
	FWIW_ARMOR40_T = "Malla y malla de placas en el nivel 40",
	FWIW_ARMOR40_B = "Los cazadores y los chamanes llevan cuero hasta el nivel 40, y luego malla. Los guerreros y los paladines llevan malla hasta el 40, y luego malla de placas. Antes del 40 el juego no te deja ponértela. En el 40, visita a tu instructor de clase si no te llega solo.",
	FWIW_ARMOR40_K = "armadura, malla, placas, malla de placas, cuero, nivel 40, instructor de clase, cazador, chamán, guerrero, paladín, mail, plate",
	FWIW_SLEEPBAG_T = "Bolsa de dormir acogedora",
	FWIW_SLEEPBAG_B = "No es una bolsa para tus cosas, sino una bolsa de dormir que extiendes. Descansa en ella un minuto: un 1% más de PE, hasta 3 veces (3%). Puedes extenderla una vez por hora. Es la recompensa al final de una cadena de misiones desde el nivel 14 que empieza en un objeto, no en una persona: Páramos de Poniente (Alianza) o Los Baldíos (Horda), luego el otro, Sierra Espolón, la presa de Loch Modan y lo alto de la Muralla de Thoradin en las Tierras Altas de Arathi (sube desde el lado de Laderas de Trabalomas, por encima de una carreta). Por el camino, la misión «Tesoros rocosos» da una bolsa de 12 espacios.",
	FWIW_SLEEPBAG_K = "bolsa de dormir acogedora, bolsa de dormir, pe, experiencia, descanso, cadena de misiones, tesoros rocosos, bolsa, 12 espacios, caja de herramientas vieja, sleeping bag",
	FWIW_RIDING_B = "Desde el nivel 40: Aprendiz jinete con el instructor de equitación de tu raza, unos 100 de oro (un 10% menos en Honorable). La misión «Aprendiendo a andar» te envía al vendedor de monturas que está junto al instructor; luego, su misión te da tu primera montura gratis (un 60% más rápida). Desde el 60: Oficial jinete, unos 1000 de oro (un 100% más rápida). Las monturas de otras razas, solo en Exaltado con ellas. Los brujos consiguen Aprendiz jinete con la misión del corcel vil en el 40 y Oficial jinete con la misión del corcel nefasto en el 60; los paladines consiguen su propio caballo gratis en el 40 (la misión de clase del caballo de guerra; el caballo en sí no necesita habilidad de equitación) y Oficial jinete con la misión del destrero en el 60. No es seguro si la misión del caballo de guerra también da Aprendiz jinete; si te falta después de esa misión, Lord Grisillo Quiebrasombras en Ciudad de Ventormenta o Danitha Morr en el Fuerte de Bandarion te lo da gratis (Blizzard, 18 de dic.). ¿Hiciste la misión del destrero antes del 25 de noviembre? También te enseñan Oficial jinete gratis. Un brujo que sigue sin Aprendiz jinete después de la misión del corcel vil lo consigue gratis con Zevrost en Orgrimmar o Ursula Deline en Ciudad de Ventormenta.",
	FWIW_RIDING_K = "equitación, montar, montura, caballo, aprendiz jinete, oficial jinete, instructor de equitación, aprendiendo a andar, oro, honorable, exaltado, corcel vil, corcel nefasto, caballo de guerra, destrero, nivel 40, nivel 60, riding",
	-- 28 Nov 2026 (Fable check B9): spell 75 = "Disparo automático" on esMX (esES "Tiro automático"), DB2 SpellName 71139.
	FBLOCK_SWAP_SW_DESC = "Activado: cuando aprendes un hechizo que va en una tecla principal, dos hechizos intercambian sus teclas. Cazador: desde Marca del cazador (nivel 6), la tecla 1 es Marca del cazador y Disparo automático pasa a Shift-Z. Mago: Explosión Arcana ocupa la 1, Bola de Fuego pasa a Ctrl-2; con la dirección Escarcha, Descarga de Escarcha ocupa la 1 y Bola de Fuego pasa a 2. Pícaro: Mutilar o Hemorragia ocupa la 1, Golpe siniestro pasa a 3. Chamán: Golpe de tormenta ocupa la 1, Descarga de relámpagos pasa a 3. MH te lo dice una vez cuando ocurre. Desactivado: las teclas se quedan como estaban.",
	-- 21 Nov 2026, Waylaid Crates: esMX client says Cajón arrebatado / Etiqueta de envío (DB2 esMX 1.60.1.71037).
	FCITY_SUB_CRATES = "Los cajones sellados y las etiquetas de envío se entregan al representante comercial de tu bando.",
	FCRATE_SW = "Ayuda con los Cajones arrebatados",
	FCRATE_SW_DESC = "En la descripción de un cajón: cada lote que acepta y cuántos tienes (bolsas y banco). Un cajón sellado o una etiqueta de envío dice dónde entregarlo, y cuando llega uno a tus bolsas, una ventana pequeña muestra el camino. Nunca en combate.",
	FCRATE_FIRST_FMT = "Tu primera etiqueta de envío da una sola vez: 50 de %s, 2000 de reputación y PE.",
	FCRATE_ON = "la ayuda con los Cajones arrebatados está activada.",
	FCRATE_OFF = "la ayuda con los Cajones arrebatados está desactivada. /mh crates on la vuelve a activar.",
	-- Warlock
	FCQ_OBJ_WL_POWERSVOID = "toma Poderes del Vacío de los Libros robados de aquí",
	FCQ_OBJ_WL_FAMILIARHEAD = "derrota a Familiares viles para conseguir 6 Cabeza de familiar vil",
	FCQ_OBJ_WL_VERGA = "toma la Tablilla de Vergua del Alijo del Filo Ardiente en la cueva (entrada en 55.0, 9.8)",
	-- not measured: Perrine's Chest
	FCQ_OBJ_WL_GRIMOIRE = "toma el Grimorio Egalin del Perrine's Chest, dentro de la torre de la Cruzada Escarlata. Allí puede estar el Capitán Perrine (nivel 9) con otros enemigos Escarlata: intenta luchar contra ellos de uno en uno",
	FCQ_OBJ_WL_BIND_FEL = "usa el Libro del conciliábulo de tus bolsas en el círculo de invocación y luego derrota al Manáfago invocado",
	-- not measured esMX: Legashi Satyr, Jaedenar Legionnaire, Felguard Sentry (esES names kept)
	FCQ_OBJ_WL_ESS_AZSHARA = "derrota a Sátiros Legashi para conseguir la Esencia vil impecable (Azshara)",
	FCQ_OBJ_WL_ESS_JAEDENAR = "derrota a Legionarios Jaedenar para conseguir la Esencia vil impecable (Jaedenar)",
	FCQ_OBJ_WL_ESS_PORTAL = "derrota a Argos guardia maldito para conseguir la Esencia vil impecable (Portal oscuro)",
	FCQ_OBJ_WL_KROSHIUS = "usa aquí el Fuego vil de tus bolsas para despertar a Kroshius y luego derrótalo para conseguir el Núcleo infernal de Kroshius",
	-- not measured esMX: Shadethicket, Fallen Sky Lake (esES words kept)
	FCQ_OBJ_WL_SCARF = "derrota a enemigos Sombramatorral alrededor del Lago Cielo Estrellado hasta que caiga una Bufanda desgastada",
	FCQ_OBJ_WL_CORMA = "derrota a Comar Villardo para conseguir el Corazón de Comar",
	FCQ_OBJ_WL_RODS = "derrota a Guardahuesos Faucedraco y Depositarios de sombras Faucedraco para conseguir 3 Vara de mediación",
	FCQ_OBJ_WL_IRONORE = "trae 25 Mena de hierro negro",
	FCQ_OBJ_WL_DRAGONSCALE = "trae 35 Dragontina negra",
	FCQ_OBJ_WL_ARCANITE = "trae 3 Barra de arcanita",
	FCQ_OBJ_WL_STARDUST = "compra Polvo estelar xorothiano a Ur'dan",
	FCQ_OBJ_WL_IMPJAR = "en el calabozo Scholomance (necesitas un grupo), usa el Diablillo en un tarro en el laboratorio de alquimia",
	-- not measured esMX: Xorothian Dreadsteed, Dreadsteed Spirit (esES names kept)
	FCQ_OBJ_WL_RITUAL = "haz el ritual en el calabozo La Masacre, ala oeste. Lleva un grupo completo y unos 15 Fragmentos de alma.|n1. Derrota a Immol'thar.|n2. Usa el Tarro de J'eevee en su plataforma. Aparecen una campana, una rueda y una vela.|n3. Tu grupo lucha contra oleadas de demonios. ¿Se para la campana, la rueda o la vela? Usa en ella la Magnetita negra (1 Fragmento de alma cada vez).|n4. ¿No vienen más oleadas? Usa los Glifos xorothianos y derrota al Corcel de la Muerte Xorothiano (élite de nivel 62). Lord Hel'nurath (también un élite de nivel 62) se une al combate.|n5. Habla con el Espíritu Corcelorror",
	-- Warrior
	FCQ_OBJ_WR_ULAG = "haz clic en la piedra con calavera (Mausoleum Trigger) junto al mausoleo y luego derrota a Ulag el Cuchilla",
	FCQ_OBJ_WR_CHARM_CRESTING = "derrota a Exiliados acuosos para conseguir 8 Talismán blasonado",
	-- not measured esMX: Cyclonian (esES name kept)
	FCQ_OBJ_WR_CYCLONIAN = "sigue a Bath'rah: invoca aquí a Ciclonio; derrótalo para conseguir el Corazón de espirálico (un élite de nivel 40: lleva ayuda)",
	FCQ_OBJ_WR_FEATHER_AMBER = "en el calabozo Templo Sumergido (necesitas un grupo), consigue 2 Pluma vudú ámbar",
	FCQ_OBJ_WR_FEATHER_BLUE = "en el Templo Sumergido, consigue 2 Pluma vudú azul",
	FCQ_OBJ_WR_FEATHER_GREEN = "en el Templo Sumergido, consigue 2 Pluma vudú verde",
	-- Hunter (Taming Rod = "Fusta de doma" on esMX; trinket = "Abalorio")
	FCQ_CHAIN_HU_CHARM = "Las misiones de El talismán del cazador (objetos como recompensa)",
	FCQ_OBJ_HU_WEBWOOD = "usa la Fusta de doma de tus bolsas en un Rondador Tejemadera y quédate quieto hasta que esté domado",
	FCQ_OBJ_HU_NIGHTSABER = "usa la Fusta de doma de tus bolsas en un Acechador sable de la noche y quédate quieto hasta que esté domado",
	FCQ_OBJ_HU_SCREECHER = "usa la Fusta de doma de tus bolsas en un Estridador estrígido y quédate quieto hasta que esté domado",
	FCQ_OBJ_HU_CRAGBOAR = "usa la Fusta de doma de tus bolsas en un Jabalí del risco grande y quédate quieto hasta que esté domado",
	FCQ_OBJ_HU_SNOWLEOPARD = "usa la Fusta de doma de tus bolsas en un Leopardo de las nieves y quédate quieto hasta que esté domado",
	FCQ_OBJ_HU_ICECLAW = "usa la Fusta de doma de tus bolsas en un Oso zarpahelada y quédate quieto hasta que esté domado",
	FCQ_OBJ_HU_ROCKHIDE = "usa la Fusta de doma de tus bolsas en un Jabalí Pielroca y quédate quieto hasta que esté domado",
	FCQ_OBJ_HU_GRAYWOLF = "usa la Fusta de doma de tus bolsas en un Lobo grisáceo del bosque y quédate quieto hasta que esté domado",
	FCQ_OBJ_HU_FORESTBEAR = "usa la Fusta de doma de tus bolsas en un Oso del bosque joven y quédate quieto hasta que esté domado",
	FCQ_OBJ_HU_DIREBOAR = "usa la Fusta de doma de tus bolsas en un Jabalí jaspeado temible y quédate quieto hasta que esté domado",
	FCQ_OBJ_HU_SURFCRAWLER = "usa la Fusta de doma de tus bolsas en un Reptador de espuma y quédate quieto hasta que esté domado",
	FCQ_OBJ_HU_SCORPID = "usa la Fusta de doma de tus bolsas en un Escórpido acorazado y quédate quieto hasta que esté domado",
	FCQ_OBJ_HU_PLAINSTRIDER = "usa la Fusta de doma de tus bolsas en un Zancudo de llanura adulto y quédate quieto hasta que esté domado",
	FCQ_OBJ_HU_STALKER = "usa la Fusta de doma de tus bolsas en un Acechador de pradera y quédate quieto hasta que esté domado",
	FCQ_OBJ_HU_SWOOP = "usa la Fusta de doma de tus bolsas en un Aguilón y quédate quieto hasta que esté domado",
	-- not measured esMX: Windsong Crawler (esES name kept)
	FCQ_OBJ_HU_WINDSONG = "usa la Fusta de doma de tus bolsas en un Reptador Canzalvaje (un cangrejo, cerca del agua) y quédate quieto hasta que esté domado",
	FCQ_OBJ_HU_GALESTRIDER = "usa la Fusta de doma de tus bolsas en un Zancavientos enfurruñado (un pájaro grande que camina) y quédate quieto hasta que esté domado",
	FCQ_OBJ_HU_VULDREN = "usa la Fusta de doma de tus bolsas en un vuldren alfa (un zorro con alas) y quédate quieto hasta que esté domado",
	-- not measured esMX: Mosshoof Courser (esES name kept)
	FCQ_OBJ_HU_ANTLERS = "derrota a Maledictores Pezuñamusgo para conseguir 2 Cornamenta perfecta de trotador",
	-- not measured esMX: Wavethrasher (esES name kept; the esMX item says "descarnador marino")
	FCQ_OBJ_HU_SCALES = "derrota a Vándalos marinos en el agua para conseguir 6 Escamas de descarnador marino",
	FCQ_OBJ_HU_MORPHAZ = "en el calabozo Templo Sumergido (necesitas un grupo), derrota a Morphaz para conseguir el Diente de Morphaz. Morphaz solo aparece tarde: derrota primero a Jammal'an el Profeta y luego a los dragones Segasueños y Sastrón",
	-- Rogue
	FCQ_CHAIN_RO_BLADE = "Hoja de astucia (una daga)",
	FCQ_CHAIN_RO_TOOLS = "Herramientas de ladrón (para Ganzúa)",
	-- not measured: Duskwood Chest
	FCQ_OBJ_RO_JOURNAL = "en lo alto de la torre, usa Porrazo en Klaven Mortoalerta (un élite: no hace falta que lo derrotes) y fuerza la cerradura del Duskwood Chest que tiene al lado. El cofre te envenena: tu Sigilo es más débil durante 7 días. El Contraveneno lo cura. O pide al Maestro Mathias Shaw la misión Toque de Zanzil: entonces te ayuda Doc Mixilpixil, en el sótano del mismo edificio",
	FCQ_OBJ_RO_FLARE = "párate en cuanto veas la torre y dispara dos veces la Pistola de bengalas. Solo después acércate al Capataz Fizzule y escribe /salute. Si te saltas esto, te ataca, y es un élite de nivel 30",
	FCQ_OBJ_RO_LOOKOUTS = "derrota a 2 Oteadores de Ventura y Cía.",
	FCQ_OBJ_RO_GALLYWIX = "derrota al Gran supervisor Puzik Gallywix (élite) para conseguir su cabeza",
	-- not measured: Goblin Lockpicks
	FCQ_OBJ_RO_VEENIX = "busca a Veenix: toma las Goblin Lockpicks, usa Robar en un Maderero de Ventura y Cía. para conseguir un Pedido de Ventura y Cía. y entrégalo a cambio de la Carga destructora",
	FCQ_OBJ_RO_HORN = "hazlo solo: deja tu grupo y guarda un espacio libre en las bolsas (con las bolsas llenas puedes perder la llave y quedarte sin el Cuerno).|n1. Entra en Sigilo en el Castillo de Colmillo Oscuro.|n2. Usa la Carga destructora en la puerta del patio.|n3. Usa Robar en Gemel, en el comedor, y en Gefel, en la primera sala a la derecha al final de la escalera, arriba. Cada uno tiene media llave.|n4. Usa una mitad para montar la llave.|n5. Abre el cofre de los establos del patio para conseguir el Cuerno de Xelthos",
	-- not measured esMX: Forest Ooze (esES name kept)
	FCQ_OBJ_RO_FRAGMENTS = "consigue 10 Trozo codificado de Mocos del bosque",
	FCQ_OBJ_RO_AZUREKEY = "en el calabozo Templo Sumergido (necesitas un grupo), consigue la Llave azur de Morphaz. Morphaz solo aparece tarde: derrota primero a Jammal'an el Profeta y luego a los dragones Segasueños y Sastrón",
	FCQ_WAIT_RO_LETTER = "espera una carta de C en tu buzón y luego vuelve al Punto de entrega",
	FCQ_WAIT_RO_INVITE = "espera una carta de C en tu buzón y luego ve al Punto de entrega",
	FCQ_WAIT_RO_EYE = "espera una carta de C: llega cuando eres de nivel 30 y visitas una capital. Léela y luego ve al Punto de entrega",
	-- Shaman
	FCQ_OBJ_SH_HOOVES = "derrota a Acechadores viles dentro y alrededor de la cueva para conseguir 2 Pezuña de acechador vil",
	FCQ_OBJ_SH_SALVE = "derrota a Chamanes Erizapúas para conseguir 2 Ungüento de ritual",
	FCQ_OBJ_SH_SIGNET = "derrota a Conversos Al'Aketh para conseguir un Sello de Akir",
	FCQ_OBJ_SH_POUCH_H = "en la cueva (entrada en 52.8, 28.8), derrota a Cultores Filo Ardiente para conseguir una Faltriquera de componentes",
	FCQ_OBJ_SH_POUCH_A = "derrota a Videntes Rompecantos para conseguir una Faltriquera de componentes (hay muchos troggs: lleva ayuda)",
	FCQ_OBJ_SH_FALADIEL = "derrota al Sacerdocielo Faladiel para conseguir el Corazón de Faladiel",
	-- not measured: Eternal Flame
	FCQ_OBJ_SH_RITUAL = "espera a que Olariaan Fuegoveloz encienda la Eternal Flame y luego usa la Antorcha de la Llama eterna de tus bolsas (no se mueve de su sitio)",
	FCQ_OBJ_SH_BRACERS = "bebe aquí la Sapta de agua de tus bolsas y luego derrota a la Manifestación de agua menor corrupta para conseguir los Brazales de manifestación corrupta",
	FCQ_OBJ_SH_BRACERS_A = "bebe la Sapta de agua de tus bolsas aquí, en el Estanque de Stendel, y derrota a la Manifestación de agua menor corrupta (nivel 22) para conseguir los Brazales de manifestación corrupta. Entrega la misión en el Santuario olvidado, junto al estanque. Tu registro de misiones dice que vuelvas con Norric: eso viene después",
	FCQ_OBJ_SH_ELEM_AIR = "trae 1 Aire elemental (cae de enemigos, o cómpralo en la Casa de subastas)",
	FCQ_OBJ_SH_ELEM_AIR_SF = "trae 1 Aire elemental (cae de enemigos)",
	FCQ_OBJ_SH_ELEM_FIRE = "trae 1 Fuego elemental (cae de enemigos, o cómpralo en la Casa de subastas)",
	FCQ_OBJ_SH_ELEM_FIRE_SF = "trae 1 Fuego elemental (cae de enemigos)",
	FCQ_OBJ_SH_ELEM_EARTH = "trae 1 Tierra elemental (cae de enemigos, o cómpralo en la Casa de subastas)",
	FCQ_OBJ_SH_ELEM_EARTH_SF = "trae 1 Tierra elemental (cae de enemigos)",
	FCQ_OBJ_SH_ELEM_WATER = "trae 1 Agua elemental (cae de enemigos, o cómpralo en la Casa de subastas)",
	FCQ_OBJ_SH_ELEM_WATER_SF = "trae 1 Agua elemental (cae de enemigos)",
	FCQ_OBJ_SH_SPIDEREYE = "derrota a arañas para conseguir 8 Ojo de araña tirosangre",
	-- Priest (Lesser Heal = "Sanación inferior" on esMX)
	FCQ_CHAIN_PR_CENARION = "Las misiones de Ogtinc (objetos como recompensa)",
	FCQ_OBJ_PR_ROBERTS = "sana a Guardia Roberts con Sanación inferior (Rango 2) y luego lánzale Palabra de poder: entereza",
	FCQ_OBJ_PR_DOLF = "sana a Montaraz Dolf con Sanación inferior (Rango 2) y luego lánzale Palabra de poder: entereza",
	FCQ_OBJ_PR_SHAYA = "sana a Centinela Shaya con Sanación inferior (Rango 2) y luego lánzale Palabra de poder: entereza",
	FCQ_OBJ_PR_KORJA = "sana a Bruta Kor'ja con Sanación inferior (Rango 2) y luego lánzale Palabra de poder: entereza",
	FCQ_OBJ_PR_KEL = "sana a Guardia de la Muerte Kel con Sanación inferior (Rango 2) y luego lánzale Palabra de poder: entereza",
	FCQ_OBJ_PR_GLANDS = "derrota a Maledictores Pezuñamusgo para conseguir 4 Glándula de trotador sano",
	FCQ_OBJ_PR_MORPHAZ = "en el calabozo Templo Sumergido (necesitas un grupo), derrota a Morphaz para conseguir la Sangre de Morphaz. Morphaz solo aparece tarde: derrota primero a Jammal'an el Profeta y luego a los dragones Segasueños y Sastrón",
	-- Paladin
	FCQ_OBJ_PA_RESURRECT = "usa el Símbolo de la vida de tus bolsas en el cuerpo de aquí",
	FCQ_OBJ_PA_RESURRECT_UD = "usa el Símbolo de la vida de tus bolsas en el cuerpo de aquí. ¿Lo perdiste? Danitha Morr, en el Fuerte de Bandarion, te da uno nuevo",
	FCQ_OBJ_PA_DEFIAS_SCRIPT = "derrota a Zahoríes bribones de Defias para conseguir la Misiva Defias",
	FCQ_OBJ_PA_DARKIRON_SCRIPT = "derrota a Espías Hierro Negro para conseguir la Misiva Hierro Negro",
	-- not measured: the quest Bailor's Ore Shipment
	FCQ_OBJ_PA_ORE = "necesitas el Envío de mena refinada de Jordan: haz aquí la misión Bailor's Ore Shipment",
	FCQ_OBJ_PA_LUMBER = "en el calabozo Las Minas de la Muerte (necesitas un grupo), derrota a Talladores de madera goblin para conseguir Madera de roble de Piedrablanca",
	FCQ_OBJ_PA_HAMMER = "en el calabozo Castillo de Colmillo Oscuro (necesitas un grupo), toma el Martillo de herrería de Jordan en el establo",
	-- no translation in Blizzard's data: Seal of the Dawn, Rune of the Dawn
	FCQ_OBJ_PA_SCOURGESTONES = "lleva puesta la Comisión de El Alba Argenta (un abalorio; el Seal of the Dawn o la Rune of the Dawn también sirven). En tus bolsas no hace nada. Luego derrota a no-muertos para conseguir 20 Piedra de la Plaga del esbirro",
	-- not measured: Supply Crates
	FCQ_OBJ_PA_HOLYWATER = "en el calabozo Stratholme (necesitas un grupo), abre Supply Crates para conseguir 5 Agua bendita de Stratholme",
	FCQ_OBJ_PA_ARCANITE = "trae 6 Barra de arcanita y 150 de oro",
	-- not measured esMX: Tendris Warpwood (esES name kept)
	FCQ_OBJ_PA_HORSEFEED = "trae aquí 20 Galleta enriquecida con maná (intendente de El Alba Argenta, desde Amistoso) y 50 de oro: esta misión da el Alimento para caballos enriquecido con maná. Luego derrota a Tendris Madeguerra en La Masacre, ala oeste (necesitas un grupo)",
	FCQ_OBJ_PA_BLACKDIAMOND = "trae un Diamante negro prístino (cae pocas veces en calabozos de nivel alto, o cómpralo en la Casa de subastas)",
	FCQ_OBJ_PA_BLACKDIAMOND_SF = "trae un Diamante negro prístino (cae pocas veces en calabozos de nivel alto)",
	FCQ_OBJ_PA_SATCHEL = "abre la bolsa que tienes en tus bolsas: dentro están el Cristal de adivinación y la barda",
	-- not measured: Great Ossuary
	FCQ_OBJ_PA_SCRYER = "en el calabozo Scholomance (necesitas un grupo):|n1. Derrota a Traquesangre en el sótano, el Great Ossuary.|n2. ¿Están todos dentro y listos? Usa allí el Cristal de adivinación.|n3. Derrota a las oleadas de espíritus (tus Sentencias son más fuertes de lo normal aquí) y luego al Caballero de la Muerte Atracoscuro.|n4. Recoge el alma perdida de su caballo y úsala.|n5. Aparece un caballo fantasma: entrega la misión allí",
	FCQ_OBJ_PA_HEAL_DEATHGUARDS = "sana a 5 Guardias de la muerte heridos con Luz Sagrada (también te hace daño a ti: vigila tu salud)",
	FCQ_OBJ_PA_TOUR_HILDA = "habla con Hilda, la Ultrajadora (va caminando por la zona)",
	-- not measured: Lumber Piles
	FCQ_OBJ_PA_STURDY_LUMBER = "recoge 12 Leña robusta de los Lumber Piles del viejo sótano que hay debajo de una de las casas de Vallesombra",
	FCQ_OBJ_PA_DRUDGES = "derrota a 8 Esclavos mancillados",
	FCQ_OBJ_PA_ATTACK_PLANS = "derrota a Frailes Escarlata y Zelotes Escarlata para conseguir los Planes de ataque de la Cruzada Escarlata",
	FCQ_OBJ_PA_SILVER_INGOT = "en el calabozo Castillo de Colmillo Oscuro (necesitas un grupo), derrota al Archimago Arugal al final y haz clic en el Lingote de plata encantado que está en la mesa de su sala",
	-- 1 Dec 2026: AreaTable.esMX 230 = "La Muralla de Cringris" (esES "Cringrís"), Forever 1.60.1.71139, GEMETEN.
	FCQ_OBJ_PA_OLD_FIREEYE = "equípate el Filo de lunaplata y golpea con él al Viejo Ojofuego (un huargen élite de nivel 25 que ronda cerca de La Muralla de Cringris: lleva ayuda). Casi no recibe daño hasta que tus golpes con esta espada rompen su protección. ¿Perdiste la espada? Ott, en Molino Tarren, vende una nueva",
	-- 1 Dec 2026: AreaTable.esMX 16602 = "Fuerte de Bandarion" (esES "Castillo Bandarion"), GEMETEN.
	FCQ_CHAIN_PA_KEEP = "Las misiones del Fuerte de Bandarion (una maza y un escudo)",
	-- Mage
	FCQ_CHAIN_MA_WINDBOUGH = "Varita ramaviento (una varita)",
	FCQ_CHAIN_MA_ROBE_H = "Togas de fuego de hechizo inferior (una toga)",
	FCQ_CHAIN_MA_GARMENT_H = "Prendas de encaje Abisal (una toga o una túnica)",
	-- not measured: A Lesson in Literacy. Off hand = "mano izquierda" on esMX (see esMX.lua, MBUFF_TXT_WEAPONITEM_OH).
	FCQ_CHAIN_MA_SPELLBOOK = "A Lesson in Literacy (el Libro de hechizos personal, para tu mano izquierda)",
	FCQ_CHAIN_MA_WATER = "Crear agua (Rango 7)",
	FCQ_OBJ_MA_BOUGH = "recoge del suelo una Rama infundida con el viento junto al santuario del viento (no brilla)",
	FCQ_OBJ_MA_CANTATION = "toma el Canto de manifestación: el pergamino que está justo detrás del instructor",
	-- not measured: The Blue Recluse
	FCQ_OBJ_MA_COFFERS_A = "baja al sótano de The Blue Recluse (la taberna): allí suele aparecer solo un Engendro de falla, arriba hay más. Usa el Canto de manifestación, golpea al Engendro de falla hasta que se quede aturdido, usa en él el Cofre de arcas de contención y haz clic rápido en el Arca de contención llena del suelo",
	FCQ_OBJ_MA_COFFERS_H = "en el puente delante de la tienda del alquimista usa el Canto de manifestación. Golpea a un solo Engendro de falla hasta que se quede aturdido, usa en él el Cofre de arcas de contención y haz clic rápido en el Arca de contención llena del suelo. Consejo: golpea solo a uno, no uses hechizos que dan a todo un grupo y retrocede por el puente: puede que entonces los demás te dejen en paz",
	FCQ_OBJ_MA_MANAGEMS = "derrota a magos de Dalaran alrededor de Molino Ámbar para conseguir 6 Gema de maná de Dalaran",
	-- not measured esMX: Carrion Recluse (esES name kept)
	FCQ_OBJ_MA_SILK = "derrota a arañas (Ermitaña carroñera) en el Cementerio del Cerro del Cuervo para conseguir 8 Seda prístina de araña",
	FCQ_WAIT_MA_BOOK = "primero lleva cualquier libro de la biblioteca al bibliotecario (los libros están en mesas y estanterías por el mundo). Después de tu primer libro, el bibliotecario te ofrece Acceso de investigación",
	FCQ_OBJ_MA_STICKS = "derrota a Trols Secacorteza para conseguir 10 Palo totémico Secacorteza",
	-- 18 Nov 2026: esMX client says Sanación inferior for spell 2052 (DB2 70959, measured; esES Curación inferior).
	FTRAVEL_NOTE_TB = "¿Buscas un zepelín? Cima del Trueno no tiene. Si conoces el punto de vuelo de Orgrimmar, vuela allí con el maestro de vuelo y toma el zepelín; la primera vez tienes que ir a pie, por Los Baldíos. Este cortacielos va a la Isla Zephras.",
	-- Boss guide (18 Nov 2026): esMX says "calabozo" where esES says "mazmorra" (CLAUDE.md, esMX overlay).
	FDG_NONE = "MH aún no tiene guía de jefes para este calabozo.",
	FDG_HINT = "Dentro de un calabozo se abre en ese calabozo. Pon a un jefe como objetivo: MH lo marca. /mh bosses lo abre.",
	FTWIN_BOSS_ABOUT = "En un calabozo: el siguiente jefe, qué hace, el consejo, la línea para tu rol y qué jefes han muerto.",
	FTWIN_BOSS_EMPTY = "Entra en un calabozo o banda de la guía de jefes de Midnight Helper. Aquí aparecerá el siguiente jefe.",
	-- Onyxia's Lair (11 Dec 2026): esMX SpellName (wowf 1.60.1.71346) 18435 "Aliento de llamas" (esES Aliento de llamarada),
	-- 6346 "Resguardo de miedo" (esES Custodia de miedo), 19633 "Empujar" (esES Mamporro). Other ONY names = esES (measured).
	FDG_ONY_1_D1 = "Fase 1: lucha en el suelo. Su Aliento de llamas quema a todos los que tiene delante. Su Barrido de cola aparta de un golpe a quien esté detrás de ella.",
	FDG_ONY_1_D4 = "Contra su rugido: Resguardo de miedo en el tanque, o un Tótem de tremor de un chamán del grupo del tanque.",
	FDG_ONY_1_D6 = "Su Empujar reduce la amenaza del tanque.",
	-- 23 Dec 2026, dungeon guide: SpellName esMX 1.60.1.71619: 11086 "Guarda de Zum'rah" (esES Guardia), 8078 "Atronar"
	-- (esES Trueno). The rest of these lines is the esES text.
	FDG_ZF_5_D2 = "Pone una guarda que no deja de llamar a esqueletos.",
	FDG_ZF_5_T = "Rompe la guarda enseguida; reserva tus interrupciones para sus descargas de sombras de grupo y su sanación.",
	FDG_ZF_5_RD = "Rompe su guarda en cuanto aparezca y luego ataca a %s mientras el tanque sujeta a los zombis; interrumpe su salva de descarga de las Sombras y su sanación.",
	FDG_BRD_14_RD = "A distancia: ponte lo más lejos posible de él. Su Atronar solo alcanza a los jugadores que están cerca de él; separarse unos de otros no ayuda.",
	FDG_BRD_14_RH = "Ponte bien lejos de él. Su Atronar alcanza a todos los que están cerca de él; sus bolas de fuego alcanzan sobre todo al tanque y a veces también a otros.",
	-- The Barrow Deeps (11 Dec 2026): esMX wowf 1.60.1.71346 ItemSparse 277136 "Broche de los Celadores" (esES de las Celadoras),
	-- Faction 2819 "Los Vigías" (esES Los Observadores), SpellName 1328906 "Ceguera de amor" (esES Loco de amor); "calabozo".
	-- Map 2974, AreaTable 618, ItemSparse 277154 = esES (measured). Quest 96265 / Thera: Wowhead esMX has no text, esES kept.
	FDG_BAR_INFO_BLACKMAW = "Otra entrada pasa por el calabozo Bastión Faucenegra (su entrada está en Azshara, 38.7, 33.4).",
	FDG_BAR_INFO_DOOR = "Los tres últimos jefes están detrás de una puerta cerrada. Para abrirla necesitas el Broche de los Celadores. Solo el jugador que fabrica el broche necesita reputación Honorable con Los Vigías.",
	FDG_BAR_7_D1 = "Atracción primigenia hechiza a jugadores y hace que caminen hacia un jefe o hacia su «alma gemela». Enraízalos, ralentízalos o atúrdelos para que nunca lleguen.",
	FDG_BAR_L_SHARD = "todos (uno de los cinco fragmentos para el Broche de los Celadores)",
	-- 16 Dec 2026: Barrow Deeps spell names, esMX DB2 build 71427 (docs/forever/RAIDNAMES_2026-12-16.md)
	FDG_BAR_1_D1 = "Pone Frío intenso a su tanque: cada acumulación hace que su Embate de helada blanca golpee un 2% más fuerte. Los tanques se turnan.",
	FDG_BAR_1_D3 = "Usa Lanzamiento de arrasanieve contra el sitio de un jugador, y Agitación de estalagmita hace brotar estalagmitas bajo los jugadores. Cada una golpea a todos los que están a menos de 5 metros.",
	FDG_BAR_3_D2 = "Khalith persigue a los jugadores. Quien es atrapado queda envuelto en una telaraña (Horca retorcida) hasta que la banda la rompe.",
	FDG_BAR_3_D3 = "Peste ruinosa envenena a toda la banda. Estocada espantosa (lanzamiento de 2 segundos) golpea muy fuerte al tanque.",
	FDG_BAR_3_T = "Quita el veneno y ten listo un defensivo o un escudo para cada Estocada espantosa. Usa ataques de área para que las dos arañas mueran casi a la vez.",
	FDG_BAR_4_D3 = "Inundación despiadada (lanzamiento de 2 segundos) golpea a toda la banda. Prensa hidráulica golpea fuerte al tanque con daño de Escarcha.",
	FDG_BAR_5_D1 = "Geoda con pulso: daño Arcano sobre toda la banda, un golpe fuerte y luego un tic cada segundo. Es la mayor parte del daño que recibe la banda.",
	FDG_BAR_6_D2 = "Orbe arcano vuela hacia su objetivo. Cada jugador al que alcanza recibe daño y Vulnerabilidad arcana durante 30 segundos, y la explosión final se debilita.",
	FDG_BAR_6_T = "Atrapa el orbe entre 3 jugadores, por turnos: quien aún tenga Vulnerabilidad arcana se queda fuera del siguiente orbe.",
	FDG_BAR_7_D2 = "Descorazonar mata al instante a un jugador hechizado.",
	FDG_BAR_8_D3 = "Tromba de las sombras golpea tres puntos, empuja a los jugadores hacia atrás y deja charcos de sombras. Hacia el 20% de salud aparece un Avatar of Vengeance, con Spirits of Vengeance que no pueden recibir daño.",
	-- Hyjal Summit (11 Dec 2026): esMX SpellName (wowf 1.60.1.71346) differs from esES for 1269404 "Descarga de velo",
	-- 1269546 "Chillido", 1289435 "Mente atormentada", 1288559 "Florecer", 1289133 "Enjambre de insectos enorme",
	-- 1270648 "Despertar sin sueños", 1270262 "Relámpago esmeralda", 1269045 "Azotasueño", 1269047 "Convocar los espíritus",
	-- 1269585 "Chirrido aterrador"; trinket = "abalorio" (as FDG_ZF_L1). Other HY spell names = esES (measured).
	FDG_HY_4_D2 = "Descarga de velo se acumula en el tanque, y cada acumulación hace que la siguiente duela más. Los tanques se turnan.",
	FDG_HY_4_D3 = "Chillido bloquea tus hechizos: interrúmpelo. Mente atormentada es una maldición: quítala.",
	FDG_HY_9_T = "Sanador: Ala'ro es tu tarea principal. Quita Florecer: es un veneno.",
	FDG_HY_11_T = "Sanador: quita Enjambre de insectos enorme. Es un veneno.",
	FDG_HY_12_D2 = "Cuando despierta del sueño (Despertar sin sueños), Nythus queda aturdido y recibe el doble de daño.",
	FDG_HY_12_D3 = "Relámpago esmeralda salta entre jugadores que están muy juntos.",
	FDG_HY_12_T = "Guarda tus grandes reutilizaciones de daño para Despertar sin sueños.",
	FDG_HY_13_D1 = "Azotasueño golpea a toda la banda con daño de Naturaleza cada 2 segundos, y más tarde ya no para nunca. Sanador: reparte bien tu maná y tus reutilizaciones.",
	FDG_HY_13_D3 = "Convocar los espíritus envía Wild Spirits que se acercan y explotan.",
	FDG_HY_13_D4 = "Sanador: quita Malignidad (un veneno) y disipa Chirrido aterrador (Magia). Cadena de relámpagos solo debe alcanzar al tanque: todos los demás se mantienen lejos de él.",
	FDG_HY_L_TANK = "tanque (abalorio, +10 de Defensa)",
	-- 16 Dec 2026: Head of Onyxia; trinket = abalorio in esMX (esES says alhaja).
	FDG_ONY_L_HEAD = "inicia una misión en tu capital (elige collar, anillo o abalorio)",
	-- Dungeon quests (21 Nov 2026): same "calabozo" swap; the other FDQ_* lines come from esES unchanged.
	FDQ_TIP_BTN_FMT = "Las misiones que debes recoger antes de entrar, quién las da y dónde.\nRecoger ahora: %d · en tu registro de misiones: %d · dentro del calabozo: %d · más tarde en una cadena: %d · hechas: %d (de %d).",
	FDQ_SEC_INSIDE = "Estas las consigues dentro del calabozo",
	FDQ_NONE = "Nuestra fuente (las guías de misiones de calabozo de Zygor) no tiene misiones para este calabozo.",
	FDQ_NOTE = "De las guías de misiones de calabozo de Zygor y de Wowhead; los lugares aún no se han comprobado en el juego. Los niveles de las misiones no están en nuestros datos.",
	FDENT_TITLE = "Misiones de calabozo",
	FDENT_INSIDE_FMT = "%d dentro del calabozo",
	FDENT_SW = "Misiones pendientes en la entrada de un calabozo",
	FDENT_SW_DESC = "Al llegar a la entrada de un calabozo: cuántas misiones te quedan para él, en tu registro o por recoger. Una vez por visita, nunca en combate, y nada si no queda ninguna.",
	FDG_CARD_SW_DESC = "Dentro de un calabozo: pon a un jefe como objetivo y una tarjeta pequeña muestra lo que hace, con un consejo. Otro objetivo la oculta. El botón de la tarjeta abre toda la guía de jefes.",
	FCQ_OBJ_WR_DEADTOOTH_KEY = "derrota a Jack Dentomuerto en su campamento para conseguir la Llave de Dentomuerto",
	FCQ_OBJ_WR_HAGGARD_BADGE = "abre la Caja fuerte de Dentomuerto en el campamento para conseguir el Distintivo del mariscal Haggard",
	FCQ_OBJ_WR_UMBRAL_ORE = "abre la Caja fuerte de Vetaferro en el Complejo Vetaferro para conseguir la Mena umbría",
	FCQ_OBJ_WR_ELUNITE_ORE = "abre Cajones de Elunite en el mar, frente a la costa, para conseguir 8 Mena de elunita",
	FCQ_OBJ_WR_STEEL_BARS = "abre el Cofre de hierro robado para conseguir las Barras de acero forjado",
	FCQ_OBJ_WR_AGAMAND_MACE = "en la cripta de los Molinos de Agamand, haz clic en el Expositor de armas de Agamand para conseguir la Maza de la familia de Agamand",
	FCQ_OBJ_WR_AGAMAND_DAGGER = "en la cripta de los Molinos de Agamand, haz clic en el Expositor de armas de Agamand para conseguir la Daga de la familia de Agamand",
	FCQ_OBJ_WR_AGAMAND_AXE = "en la cripta de los Molinos de Agamand, haz clic en el Expositor de armas de Agamand para conseguir el Hacha de la familia de Agamand",
	FCQ_OBJ_WR_AGAMAND_SWORD = "en la cripta de los Molinos de Agamand, haz clic en el Expositor de armas de Agamand para conseguir la Espada de la familia de Agamand",
	FCQ_OBJ_WL_SORANRUK_FRAGMENTS = "en el calabozo Cavernas de Brazanegra (necesitas un grupo), derrota a Acólitos Crepusculares para conseguir 3 Trozo Soran'ruk",
	FCQ_OBJ_WL_SORANRUK_LARGE = "en el calabozo Castillo de Colmillo Oscuro (necesitas un grupo), derrota a Almanegras Colmillo Oscuro para conseguir el Trozo de Soran'ruk grande",
	FCQ_CHAIN_WL_IMPREQUEST = "Pedido de un diablillo (un bastón, un abalorio o una toga)",
	FCQ_OBJ_WL_FELCLOTH = "lleva 1 Tela vil contigo antes de ir (Casa de subastas, o de sátiros y demonios en Frondavil)",
	FCQ_OBJ_WL_FELCLOTH_SF = "lleva 1 Tela vil contigo antes de ir (de sátiros y demonios en Frondavil)",
	FCQ_CHAIN_SH_TEMPEST = "Las armas de la Tempestad (una maza de dos manos o un arma de puño, y un escudo)",
	FCQ_OBJ_SH_TATTERED_NOTE = "en el calabozo Horado Rajacieno (necesitas un grupo), derrota a Charlga Filonavaja para conseguir la Nota raída",
	FCQ_OBJ_SH_TWISTED_WATER = "derrota a múrlocs Ancalodo para conseguir 5 Tótem de agua retorcido (son de nivel 35-38)",
	FCQ_OBJ_SH_TWISTED_EARTH = "derrota a Perdidos para conseguir 5 Tótem de tierra retorcido (son de nivel 34-39)",
	FCQ_OBJ_SH_TEMPEST_RITUAL = "en las pozas de vapor, ve al pequeño círculo azul con la bolsa e inicia el ritual (haz clic en la bolsa o usa los Tótems corruptos de tus bolsas: solo una vez cada 10 minutos). Llegan oleadas de elementales, luego el jabaespín Ailgrha Colmillogrieta y la Tempestad devastadora. Derrota a la Tempestad CERCA del círculo y despoja el Ojo de la tempestad (élites de nivel 40: lleva ayuda)",
	-- 7 Dec 2026, Extras (bag chains + free mount): esMX GlobalStrings 71309 INVTYPE_TRINKET "Abalorio" (esES Alhaja),
	-- EXHAUSTION_LABEL "Fatiga" (esES Cansancio), FACTION_STANDING_LABEL6 "Honorable" (esES Honrado). Rest = esES.
	FCQ_HY_BODY = "%s (una bolsa de 18 huecos) y %s (un abalorio: 5%% más rápido al correr y al nadar). Tres misiones desde el nivel %d, para todas las clases. Empieza en %s, luego %s: allí consigues 4 cartas de los yetis y después vuelves.",
	FCQ_RB_TIP_SWIM = "mar adentro, en la plataforma petrolífera: bebe la poción de la misión (nadar más rápido) y nada hacia el sur, más allá de la primera isla, hasta la plataforma; sube por la rampa hasta arriba. Nadas por la zona de fatiga, así que no te detengas. Los jugadores dicen que otros efectos de nado no se suman a la poción. ¿Perdiste la poción? Un vendedor de Bahía del Botín vende una nueva.",
	FCQ_MOUNT_BODY = "Desde el nivel %d, el instructor de equitación de tu raza en %s te da una misión: aprender a montar. Eso se lo compras al instructor: 100 de oro (90 de oro cuando tu reputación con la facción de tu raza sea Honorable). Entrega esa misión al vendedor de monturas que está cerca (Cielonatos: al mismo instructor), que te da una segunda misión. Mira las monturas que hay allí y elige una: esa montura es gratis.",
	FCQ_OBJ_MOUNT_LEARN = "Aprende a montar aquí: 100 de oro (90 de oro en Honorable)",
	FCAMP_BAG_READY_FMT = "Se acabó %s de tu bolsa de dormir (el beneficio de experiencia de la propia bolsa, no el descanso de una posada). Tu %s ya está lista otra vez: extiéndela y acuéstate en ella 3 minutos para obtener +3%% de experiencia.",
	FCAMP_BAG_SLEEP_FMT = "Estás junto a una bolsa de dormir: acuéstate dentro. Cada minuto da una acumulación de %s (+1%% de experiencia cada una); tienes %d de %d.",
	FCAMP_BAG_MOUNTED = "Estás junto a una bolsa de dormir, pero sobre una montura: bájate primero, no puedes dormir en ella sobre una montura.",
	FDNS_CAMP_LIE = "Bolsa de dormir: acuéstate",
	FDNS_CAMP_MOUNT = "Bolsa de dormir: baja de la montura",
	FDNS_CAMP_READY = "Tu bolsa de dormir está lista",
	FDG_DROWN_2_D1 = "Dos sacerdotisas escamasalada lo sanan.",
	FDGP_ARMORY = "Arsenal",
	FDG_SM_7_D3 = "El cofre detrás de él guarda la llave Escarlata: la necesitas para las puertas del Arsenal y la Catedral.",
	-- 19 Dec 2026: quest 96800 = "Atrasado" on esMX (esES "Fuera de plazo"), Wowhead Forever tooltip esMX, GEMETEN
	FDG_SM_7_D4 = "Alianza: la misión Atrasado pide un libro rojo de su sala. Hay jugadores que lo encontraron en la mesa de la derecha; no parece que lo suelte él.",
	FDG_BRD_6_D1 = "Un elemental de fuego en el Yunquenegro, sobre una plataforma encima de la lava; una misión de la Alianza y otra de la Horda piden su muerte.",
	FDG_DIRE_16_D1 = "Un raro: no siempre está; cerca de las rampas junto al Magister Kalendris.",
	FDGP_SERVICE_GATE = "Entrada de Servicio",
	FDG_STRAT_17_D1 = "Su Llave de la ciudad abre la Entrada de Servicio: con ella, en las siguientes partidas puedes saltarte el lado de la Entrada Principal.",
	FDG_STRAT_17_D2 = "Si vienes de la Entrada Principal, lo encuentras junto a la capilla al inicio del lado no-muerto; abre la Entrada de Servicio y él corre a un sitio justo antes de la Plaza Degolladero.",
	FDG_THANES_L2 = "tanque (pechera de malla, armadura extra)",
	FDG_BFD_L3 = "tanque (pechera de malla, armadura extra)",
	FDG_WC_L3 = "portador de malla de Fuerza (+10 de Fuerza)",
	FDG_EXCAV_L3 = "portador de malla: tanque o cuerpo a cuerpo (+12 de Aguante, +golpe)",
	FDG_BRD_8_D1 = "Opcional: abre las doce arcas de reliquias de la Cámara Negra con llaves que caen dentro del calabozo.",
	FDG_BRD_12_D1 = "Espera en El Taller; los gólems que están cerca de él cobran vida y lo ayudan.",
	FDG_BRS_L3 = "sanador con cuero (+20 de sanación, +18 de Intelecto; pieza de conjunto de calabozo)",
	FDG_BMAW_1_D1 = "Un oso grande en una cueva cerca del inicio del calabozo.",
	FDG_BRS_6_D1 = "Opcional: necesitas la misión de Warosh. Antes en el calabozo, despoja la Cabeza de Omokk y una Pica férrea, combínalas y ponlas en el montón de cabezas de ogro.",
	FDG_SCHOLO_1_D2 = "Opcional: solo viene cuando pones la Sangre inocente en el brasero del porche; la suelta la Administradora de sangre de Kirtonos, un demonio al principio del calabozo.",
	FDG_RFD_2_D1 = "Opcional: habla con el prisionero Belnistrasz y acepta su misión; Faucepeste aparece al final, mientras proteges a Belnistrasz en el ídolo jabaespín.",
	FDG_RFD_2_T = "Mantén a todos los enemigos lejos de Belnistrasz; contra Faucepeste, los lanzadores de hechizos y el sanador se quedan a distancia: su hedor impide lanzar hechizos cerca de él.",
	FDG_ST_1_D1 = "Opcional: solo surge en la charca de La Fosa del Rechazo después de que hagas clic en las seis Estatuas Atal'ai que la rodean en el orden correcto: sur, norte, suroeste, sureste, noroeste, noreste.",
	FDG_ST_5_D1 = "Aparece con Segasueños en la gran sala central cuando Jammal'an ha muerto.",
	FDG_ST_5_T = "Sepáralo de Segasueños si puedes; tanquéalo contra una pared, de espaldas al grupo.",
	FDG_ST_6_D1 = "Aparece con Hazzas en la sala que hay delante de la Sombra de Eranikus cuando Segasueños y Sastrón han muerto.",
	FDG_ST_7_D1 = "Aparece con Morphaz en la sala que hay delante de la Sombra de Eranikus cuando Segasueños y Sastrón han muerto.",
	FDG_BRD_2_T = "Encárgate de él, y del Maestro de canes Grebmar, antes del Círculo de la Ley.",
	FDG_BRD_5_D1 = "Está arrodillado ante el monumento del Santuario de Thaurissan, donde terminas la misión de la Llave de Forjatiniebla.",
	FDG_BRD_9_D3 = "Suelta Ferrovil: colócalo en el monumento del Santuario de Thaurissan para terminar la misión de la Llave de Forjatiniebla.",
	FDG_BRD_18_D1 = "Empieza cuando hablas con Condena'rel en la Tumba del Invocador; luego los siete espíritus enanos luchan contra ti por turnos.",
	FDG_BRD_L1 = "cuerpo a cuerpo (abalorio, +12 de poder de ataque, probabilidad de un ataque extra)",
	FDG_DIRE_9_D2 = "Recorrido de tributo: repara la trampa rota de su camino con Aceite de Escarcha y un Trasto de torio, y se queda congelado en ella.",
	FDG_DIRE_10_D3 = "Recorrido de tributo: ponte un Disfraz de ogro Gordok y habla con él; se marcha.",
	FDG_DIRE_L1 = "lanzador de hechizos/sanador (maza de mano derecha, +68 de poder con hechizos)",
	FDG_DIRE_L7 = "lanzador de hechizos (espada de mano derecha, +72 de poder con hechizos)",
	FDG_BRS_1_D3 = "Puede soltar una de las tres gemas para el Sello de ascensión, la llave de Cumbre de Roca Negra superior.",
	FDG_BRS_8_D2 = "Poco después de que muera, entra corriendo Gizrul el Esclavista.",
	FDG_BRS_11_D1 = "La puerta de Cumbre de Roca Negra superior solo se abre si alguien del grupo lleva el Sello de ascensión, de una cadena de misiones que empieza en Cumbre de Roca Negra inferior.",
	FDG_BRS_12_D1 = "Opcional: toca la Llama paternal al fondo de la sala de los huevos para iniciar oleadas de dragonantes; él llega el último.",
	FDG_BRS_15_D2 = "Luego entra Rend montado en su dragón Gyth, que lanza fuego y ácido delante de él.",
	FDG_BRS_15_D3 = "Cuando Gyth tiene poca salud, Rend salta y lucha solo: gira y golpea a todos los que tiene delante.",
	FDG_BRS_15_T = "Trae un segundo tanque para Rend; mata primero a Gyth, y los de cuerpo a cuerpo salen de su giro.",
	FDG_BRS_L5 = "cuerpo a cuerpo (espada de mano derecha, +1% de crítico)",
	FDG_SCHOLO_1_D1 = "La puerta del portal está cerrada: un jugador necesita la Llave esqueleto (cadena de misiones La llave de Scholomance), o trae un pícaro con Ganzúa 280 o una Carga de seforio potente.",
	FDG_SCHOLO_2_D3 = "Suelta la Bolsa de los horrores de Krastinov para una misión de Eva Sarkhoff.",
	FDG_SCHOLO_5_D1 = "Está en la Sala de la Visión con Marduk; la misión Gambito del Alba trata de él.",
	FDG_SCHOLO_6_D3 = "Para una misión, usa primero el Libro de Memorias del Alma sobre él: lo vuelve mortal.",
	FDG_SCHOLO_7_D1 = "Opcional: solo para las misiones del conjunto de calabozo 2; invócalo en la sala de Ras Murmuhielo con el brasero de esas misiones.",
	FDG_STRAT_7_D1 = "Guarda su caja fuerte en el Bastión Escarlata; contiene el Medallón de fe para una misión de Aurius.",
	FDG_DAL_INFO_KEY = "Horda: para entrar por las cloacas necesitas la Llave de las Cloacas de Dalaran. Viene con la misión El corazón de la perturbación.",
	FDG_DAL_INFO_ALLY = "Alianza: la misión El corazón de la perturbación también da la Llave de las Cloacas de Dalaran. No estamos seguros de que la necesites para entrar.",
	FDG_DAL_2_D1 = "Opcional: aparece cuando usas el Tomo de Dalaran sobre una runa morada en las cloacas, pasado el primer jefe.",
	FDG_DAL_2_D2 = "El tomo se hace con el Tomo oscuro de la mesa de Arugal en el Castillo de Colmillo Oscuro, en un cristal azul de Molino Ámbar.",
	FDG_GNOMER_1_D1 = "Opcional: solo aparece en un evento: habla con la Maestra Destructora Emi Plomocorto en la cueva cerca de la entrada.",
	FDG_SM_L12 = "sanador (maza de mano derecha, +94 de sanación)",
	FDG_DROWN_5_D2 = "Solo aparece cuando todas las Ofrendas eternas de esa sala han muerto.",
	FDG_DROWN_8_D1 = "Un raro: no siempre está; de camino al Elemental primitivo.",
	FDG_KROL_L1 = "lanzador de hechizos/sanador (daga de mano derecha, +52 de poder con hechizos)",
	FDG_ULDA_1_T = "Interrumpe sus rayos; quien tenga el Medallón de Gni'kiv recoge también el bastón.",
	FDG_ULDA_2_D3 = "El cofre de su sala guarda el Medallón de Gni'kiv: la otra mitad de la llave hacia Hierraya.",
	FDG_ULDA_6_D1 = "Un lanzador de fuego con Geólogos de Forjatiniebla como ayudantes.",
	FDG_ULDA_L1 = "lanzador de hechizos/sanador (maza de mano derecha, +54 de poder con hechizos)",
	FDG_ZF_8_T = "Lucha contra ellos solo si alguien necesita la Vara divinomática; mata primero a su sanador.",
	FDG_ZF_L1 = "sanador/lanzador de hechizos (abalorio, maná cada 5 s)",
	FDG_MARA_L1 = "cualquiera (abalorio: quita un veneno, +12 de resistencia a la Naturaleza)",
	FDG_MARA_L3 = "cuerpo a cuerpo con dos armas (arma de puño de mano izquierda, veneno al golpear)",
	FDG_MARA_L5 = "lanzador de hechizos/sanador (espada de mano derecha, +60 de poder con hechizos)",
	FDG_ALCAZ_3_D1 = "En el piso inferior; dos Capellanes de Alcaz luchan con ella.",
	FDG_RFC_L1 = "sanador (maza de mano derecha, +33 de sanación)",
	FDG_RFC_L3 = "cuerpo a cuerpo (espada de mano derecha)",
	FDG_THANES_L3 = "cuerpo a cuerpo de Fuerza (hacha de mano derecha)",
	FDG_LORD_L2 = "lanzador de hechizos/sanador (maza de mano derecha, +24 de poder con hechizos)",
	FDG_SFK_L3 = "sanador/lanzador de hechizos (abalorio, maná cada 5 s)",
	FDG_STOCKS_L1 = "lanzador de hechizos/sanador (espada de mano derecha, +34 de poder con hechizos)",
	FDG_STOCKS_L2 = "cuerpo a cuerpo de Fuerza (hacha de mano derecha)",
	-- 16 Dec 2026: dungeon review, esMX spell names (docs/forever/DGCHECK_BOUW_2026-12-16.md)
	FDG_BMAW_8_T = "Se enfurece; quítale su Fuego lunar.",
	FDG_EXCAV_2_T = "Limpia primero los raptores ocultos en la hierba; lucha en la cala de los crocoliscos ya limpia, a la izquierda. No lo lleves de vuelta al primer jefe, o se reinicia. Un Tótem de tremor o Resguardo de miedo ayuda contra su miedo.",
	FDG_LORD_3_D2 = "Luego un combate normal: golpea fuerte al tanque y lo envenena, como Marchitacolmillos.",
	FDG_SHAPER_1_D2 = "Su Arremetida poderosa empuja al tanque hacia atrás; luego el jefe va tras otro jugador.",
	-- esMX client: Deviate Shambler 5761 = Arrastrapiés descarriado (Wowhead Forever tooltip, 16 Dec 2026; esES Arrastrado descarriado).
	FDG_WC_4_T = "Con él hay un Druida del Colmillo y un Arrastrapiés descarriado: controla al druida y mata primero al Arrastrapiés descarriado. A distancia: mantente lejos de él.",
	-- esMX client says Forzar cerradura for Pick Lock 1804 (DB2 70959, measured; esES Ganzúa).
	FOV_Q_OPENABLES_DESC = "Un botón que aparece cuando tus bolsas tienen una caja, una bolsita o una almeja que puedes abrir. Un clic abre una. Las cajas cerradas con llave se quedan fuera (primero Forzar cerradura de un pícaro o una llave). Oculto en combate. Lo mismo que /mh open on|off.",
	FCQ_PRE_WL_POTION = "primero compra Pociones enigmáticas a Gorzeeki Ojovago (unas 6 de oro por 3): las necesitas para atravesar Jaedenar. Lleva también 150 de oro para el Polvo estelar xorothiano de después",
	FCQ_PRE_PA_BISCUITS = "primero consigue 20 Galleta enriquecida con maná del intendente de El Alba Argenta (desde Amistoso): las necesitas para el Alimento para caballos enriquecido con maná. No hagas el viaje sin ellas",
	FCQ_PRE_PA_COMMISSION = "primero consigue la Comisión de El Alba Argenta, un abalorio, con una misión de la Oficial Argenta Purocorazón en el Campamento del Orvallo (¿la tienes en el banco? Sácala de allí) y póntela. Sin ella no encuentras piedras de la Plaga",
	-- esMX: Tarro de J'eevee 18663, Glifos xorothianos 18670 (DB2 70959, measured).
	FCQ_PRE_WL_RITUAL = "primero compra el Tarro de J'eevee, una Magnetita negra y los Glifos xorothianos a Gorzeeki Ojovago (unos 250 de oro en total): el ritual de La Masacre necesita los tres. No hace falta si te acompaña un brujo que ya los tiene y hace el ritual",
	FCQ_PRE_PR_HEAL2 = "primero aprende el segundo rango de Sanación inferior con tu instructor (desde el nivel 4): la misión pide ese rango",
	FCQ_OBJ_MA_BRAMBLE = "en el Círculo de Vínculo Exterior, derrota a los Exiliados tronadores de uno en uno. Luego usa un Palo totémico Secacorteza de tus bolsas en la Piedra de Vínculo Exterior (la piedra del centro): esto gasta los 10 palos. Espera unos diez segundos y haz clic en la Zarza electrificada antes de que pase un minuto",
	FCQ_OBJ_MA_PLUCKY = "selecciona a Johnson el \"Desplumado\" (un pollito), escribe /beckon y luego habla con él y pídele la frase",
	-- not measured: the wing name "Library"
	FCQ_OBJ_MA_RITUALS = "en el calabozo Monasterio Escarlata, Biblioteca (necesitas un grupo), toma el libro Rituales de Poder de la estantería de la izquierda en el último pasillo largo",
	FCQ_OBJ_MA_POWERSOURCE = "en el calabozo Uldaman (necesitas un grupo; esta puerta trasera es la más cercana), derrota a la Centinela obsidiana para conseguir la Fuente de poder obsidiana",
	-- not measured: Shallow Grave
	FCQ_OBJ_MA_PAPYRUS = "en el calabozo Zul'Farrak (necesitas un grupo), consigue 8 Papiro farraki de las Shallow Graves y de los zombis que salen de ellas",
	FCQ_OBJ_MA_SHARD = "en el calabozo Templo Sumergido (necesitas un grupo), consigue el Fragmento arcano de Morphaz. Morphaz solo aparece tarde: derrota primero a Jammal'an el Profeta y luego a los dragones Segasueños y Sastrón",
	-- not measured esMX: Hydrospawn (esES name kept)
	FCQ_OBJ_MA_HYDROSPAWN = "en el calabozo La Masacre, ala este (necesitas un grupo), derrota a Hidromilecio para conseguir la Esencia de Hidromilecio",
	-- not measured esMX: Warlord Krellian (esES name kept)
	FCQ_OBJ_MA_SHELL = "derrota a Barbascamas, una tortuga grande que está en una cueva, para conseguir la Concha centelleante. Es un élite raro de nivel 52, así que puede que no esté: espera o vuelve a mirar más tarde. Si tu misión se llama Señor de la Guerra Krellian: está en el Templo de Zin-Malor (41.0, 53.1)",
	-- not measured esMX: Polymorph Clone (esES name kept)
	FCQ_OBJ_MA_CLONES = "guarda la Concha centelleante en tus bolsas y lanza Polimorfia a un naga Látigo de Ira. Después de unos segundos aparecen pequeños Clones polimórficos: derrótalos, tienen muy poca salud. El naga se despierta otra vez y te ataca, y matarlo no cuenta. Repite hasta tener 50 clones",
	-- 17 Nov 2026: the overview (/mh overview, ForeverOverview.lua): FOV_*, FDUNG_IN_ENEMY_FMT
	-- LEGACY_BUTTON is "Legado" on esMX ("Banda antigua" on esES; LEGACY_VERIFIED ch. 10). Camping (1308027) is
	-- "Campamento" on esMX ("Acampando" on esES); tab and camp words as in ForeverHowToPlay_esMX.lua ("Campamento",
	-- "elemento de campamento").
	FOV_TAB_CAMP = "Campamento",
	-- GlobalStrings LEGACY_BUTTON esMX (LEGACY_VERIFIED r.341); esES says "Banda antigua"
	FOV_TAB_LEGACY = "Legado",
	FOV_TIP_TAB_CAMP = "Campamento: lo que MH puede leer ahora de tus buffs de campamento, y cómo funciona el campamento.",
	FOV_LABEL_CAMP_HOW = "CÓMO FUNCIONA EL CAMPAMENTO",
	FOV_TIP_CAMP_BENEFITS = "El buff de campamento: 1 hora, una línea por cada elemento de campamento junto a la hoguera.",
	FOV_TIP_CAMP_COOLDOWN = "Todos los elementos de campamento comparten una espera de 1 hora.",
	FOV_TIP_LEG_AVAIL = "Puntos que este personaje aún puede gastar. Pulsa el botón Legado en la barra de menú.",
	-- 17 Nov 2026 (late): overview front door, Now list, trainer page
	-- Tab names on esMX: "Campamento" and "Legado" (see above).
	-- 12 Dec 2026: eight tabs, now with Extras. Our own translation, not checked by a native speaker.
	CMDLIST_OVERVIEW = "WoW Forever: abre o cierra el resumen de Midnight Helper, con ocho pestañas: Ahora, Tu clase, Extras, Buscar, Profesiones, Calabozos y grupo, Teclas y macros y Personajes. /mh, Alt+M y el botón del minimapa también lo abren.",
	-- 17 Nov 2026, product plan steps 4-5 (Find, Your class, Keys & macros)
	-- Tab name "Campamento" on esMX ("Acampando" on esES, see above).
	FOV_TIP_TAB_CLASS = "Cómo se juega tu clase, todas tus misiones de clase y Campamento. Cambia arriba en la página.",
	-- 17 Nov 2026, product plan steps 6-9 (Professions, Dungeons & group, Characters, gear page)
	-- dungeon = "calabozo" on esMX (esMX.lua header); AddOns = "Accesorios" on esMX (as esMX.lua SET_LAUNCH_HINT).
	SETWIN_OPEN_TIP = "Abre la ventana con toda la configuración.",
	FOV_TAB_DUNG = "Calabozos y grupo",
	FOV_TIP_TAB_DUNG = "Qué calabozos van con tu nivel y el camino hasta su entrada, tus bandas bloqueadas y ayuda para tu grupo.",
	FOV_LABEL_DUNG = "CALABOZOS",
	FOV_TIP_CARD_DUNG = "Cada calabozo con sus niveles y la zona de su entrada, de menor a mayor. Camino pone la flecha en la entrada.",
	FOV_TIP_DUNG_ONLYMINE = "Activado: solo los calabozos que van con tu nivel ahora y los que están uno o dos niveles por encima. Desactivado: todos los calabozos.",
	FOV_DUNG_ST_LOW = "Demasiado bajo para ti",
	FOV_TIP_DUNG_ST_FIT = "Tu nivel está dentro del rango de este calabozo.",
	FOV_TIP_DUNG_ST_LOW = "Estás por encima de los niveles de este calabozo: aquí ya queda poca XP.",
	FOV_DUNG_NONE_FMT = "Aún no hay ningún calabozo para el nivel %d. Los primeros empiezan en el nivel %d. Desactiva \"Solo para mi nivel\" para verlos todos.",
	FOV_GROUP_XP_RULE = "En un calabozo, nadie del grupo recibe XP por un enemigo si alguien del grupo está más de 12 niveles por encima de él.",
	-- 18 Nov 2026: search bar, "calabozo" instead of esES "mazmorra".
	-- 12 Dec 2026: raids, bosses and boss-guide items too (banda, guía de jefes as the esES pack). Our own translation, not checked by a native speaker.
	FOV_SEARCH_HINT = "Buscar todo: instructor, banco, misión, calabozo, jefe, macro…",
	FOV_SEARCH_TIP = "Escribe una palabra: un instructor, una profesión, una tienda, el banco o la posada, una misión de clase, un calabozo o banda, un jefe u objeto de la guía de jefes, una macro, un ajuste o un comando /mh. Haz clic en una línea o pulsa Intro para ir allí. Empieza con @ para buscar en un solo tipo: @find, @quest, @dungeon, @raid, @boss, @item, @macro, @setting, @tool, @command.",
	-- 18 Nov 2026: reputation & currency page, rares, scroll hint
	-- Only the lines whose game words esMX shows differently, measured in Forever 1.60.1.70959 esMX (ItemSparse,
	-- ItemSet, AreaTable, CurrencyTypes, SkillLine, SpellName, GlobalStrings: Honorable/Venerado, MAP_LEGEND_RARE
	-- "Rara", MAP_LEGEND_RAREELITE "Raro de élite") and Wowhead Forever tooltips esMX. Not measured, kept English as
	-- in esES: Artisan's Tier, Nightclaw Mantle, Outrunners, "Hail the Dragonslayer", "Brawl at the Maul".
	-- The page Level 60, now what? (31 Dec 2026). Our own translation, not checked by a native speaker.
	FL60_HYJAL_B_HCNOTE = "Modo Extremo: no hagas las misiones de élite sin grupo.",
	FL60_ONYXIA_B = "Onyxia es un jefe de banda: luchas contra ella con 40 jugadores, y cada uno necesita un Amuleto Pirodraco. Lo consigues con una larga cadena de misiones. Por qué tan pronto: la cadena te lleva a calabozos que harás de todos modos por el equipo. Algunas partes necesitan un grupo, y termina en Cumbre de Roca Negra superior, detrás de una puerta cerrada (mira el paso 6). Así que empieza ahora y termínala más adelante. El botón señala a quien da la primera misión.",
	FL60_ONYXIA_B_HCNOTE = "Modo Extremo: no hagas las partes de élite de esta cadena sin grupo.",
	FL60_DUNGEONS_T = "Haz calabozos que no piden llave",
	FL60_DUNGEONS_B = "Buenos para empezar: La Masacre, ala este, Cumbre de Roca Negra inferior y la Entrada Principal de Stratholme. Por qué: los jefes sueltan mejor equipo, y con él te preparas para los calabozos más difíciles y las bandas.",
	FL60_DUNGEONS_B_HC = "Buenos para empezar: La Masacre, ala este, Cumbre de Roca Negra inferior y la Entrada Principal de Stratholme. Por qué: los jefes sueltan mejor equipo. Tómate tu tiempo, porque en un reino en modo Extremo la muerte es definitiva. Con nivel 60 no puedes entrar en un calabozo de nivel inferior con jugadores de menos de 60.",
	FL60_REALS_B = "Los jefes de los calabozos de nivel alto sueltan Reales de Minahonda deslustrados, un dinero especial. Las guías dicen que cada jefe los da solo una vez al día. Pix Xizzix, en Bahía del Botín, vende equipo a cambio de ellos; la mayoría de las piezas cuestan de 50 a 125. Por qué: eliges tú el objeto, así que no necesitas suerte. Puedes tener 165 como máximo, así que gástalos a tiempo. En Bahía del Botín también está la misión semanal «In Demand»: pide objetos de tres jefes concretos, a menudo en calabozos con una puerta cerrada. La recompensa es una bolsa con oro, no Reales.",
	FL60_KEYS_T = "Consigue las llaves de los calabozos más difíciles",
	FL60_KEYS_B = "Cumbre de Roca Negra superior, Scholomance, la Entrada de Servicio de Stratholme y las alas oeste y norte de La Masacre tienen puertas cerradas. Basta con una llave por grupo, así que sin llave puedes ir con alguien que tenga una. Por qué tener la tuya: así puedes formar un grupo tú. La guía de jefes de cada calabozo te dice de dónde sale su llave.",
	FL60_KEYS_B_HCNOTE = "Modo Extremo: estos son los calabozos más difíciles. Ve solo con muy buen equipo y un grupo de confianza.",
	FL60_RAIDS_T = "Prueba tu primera banda: Las Cavernas del Túmulo",
	FL60_RAIDS_B = "Una banda es un calabozo para un grupo más grande. Las Cavernas del Túmulo es para 10 jugadores, la más pequeña. Los jugadores dicen que los cinco primeros jefes van bien con buen equipo de calabozo; los tres últimos están detrás de una puerta cerrada. Después viene La Cima Hyjal, con 20 jugadores. Por qué cada semana: un jefe de banda da botín una vez por semana.",
	FL60_RAIDS_B_HC = "Una banda es un calabozo para un grupo más grande. Las Cavernas del Túmulo es para 10 jugadores, la más pequeña. No tengas prisa en un reino en modo Extremo: un combate perdido y tu aventura en modo Extremo se acaba. Ve solo con muy buen equipo y un grupo de confianza.",
	FL60_RIDING_B = "Con Oficial jinete cabalgas más rápido. Los jugadores pagan unos 1000 de oro, o unos 900 si estás en Honorable (un rango alto de reputación) con tu ciudad natal. Las guías dicen que después tu primera montura rápida es gratis, así que no compres una demasiado pronto. Por qué al final: ahorra tiempo, pero no te hace más fuerte en combate. Los paladines y los brujos lo consiguen con su misión de clase en el nivel 60.",
	FL60_PVP = "¿Te gusta luchar contra otros jugadores? Los campos de batalla dan Puntos de honor, y con ellos puedes comprar equipo. Puedes hacerlo además de estos pasos, o en lugar de los calabozos.",
	FL60_PVP_HC = "En los reinos en modo Extremo los campos de batalla están cerrados, así que allí no puedes conseguir equipo con Puntos de honor.",
	FOV_TIP_SUB_REP = "Tus monedas (Puntos de honor, Puntos de rango, Favor del mercader, Real de Minahonda deslustrado, Vales de la Luna Negra) y los grupos que importan: tu rango, cuánto llevas, la siguiente recompensa y cómo llegar a ella.",
	FREP_NOTE = "Las recompensas y el \"cómo\" vienen de guías de jugadores (noviembre de 2026) y no están comprobados en el juego, salvo la Vaina de semilla estimulante. Los rangos, los puntos y las monedas se leen del juego.",
	FREP_HOW_HYJAL = "5 misiones en Monte Hyjal a nivel 59-60. Aún no se sabe cómo llegar a Venerado.",
	FREP_R_HYJAL_7 = "Vaina de semilla estimulante (nivel 60): lleva 2 piezas de Artisan's Tier en vez de 1",
	FREP_R_BARKSKIN_8 = "Defensor de los piel de corteza",
	FREP_HOW_ARGENT = "Lleva la Comisión de El Alba Argenta, mata no-muertos y entrega piedras de la Plaga (20, 10 o 1 por entrega).",
	FREP_R_ARGENT_5 = "Galletas enriquecidas con maná en el intendente",
	FREP_R_ARGENT_7 = "encantamientos de hombros (con Muestras de valor de El Alba Argenta)",
	FREP_HOW_TIMBERMAW = "Mata furbolgs Muertobosque y Nevada; entrega 5 plumas o 5 cuentas, o 5 cuernos Legashi o 5 faltriqueras Faucenegra.",
	FREP_R_TIMBERMAW_8 = "Defensor de los Fauces de Madera (la mitad del tiempo de reutilización en Forever)",
	FREP_HOW_THORIUM = "Entrega mena de hierro negro, escamas y cuero del Núcleo en La Garganta de Fuego y Profundidades de Roca Negra (nivel 50-60).",
	FREP_HOW_CENARION = "Misiones en Silithus. Entregar una y otra vez «Texto Crepuscular codificado» está desactivado en Forever (Blizzard, 25 nov.).",
	FREP_R_CENARION_5 = "patrones de sastrería y diseños de herrería",
	FREP_HOW_NIGHTCLAW = "Entrega orejas de cultistas en Isla Zephras.",
	FREP_R_NIGHTCLAW_7 = "Ardilla Ventarrosombra (una mascota)",
	FREP_HOW_MERCHANT = "Libranzas del artesano (cada una solo una vez), las misiones únicas You're Hired! (3000 puntos) y Special Deliveries (4000), la misión de la Etiqueta de envío (2000) y, a partir de Amistoso, un cajón vacío con un Recibo de entrega falsificado.",
	FREP_R_MERCHANT_5 = "recetas por Favor del mercader",
	FOV_FIND_SEC_RARE = "Criaturas raras",
	FRARE_SUB = "Criaturas raras con un motivo para ir: una mascota, una misión, una receta o buen botín. Solo las que tu bando puede atacar, la más cercana primero. No se marca nada: el juego no nos dice a quién has matado.",
	FRARE_SUB_ZONE = "Cada criatura rara de esta zona que pudimos situar, la más cercana primero, con su nivel. De la mayoría no sabemos qué bando puede atacarlas: a una que sale en verde (amistosa) no la puedes combatir.",
	FRARE_HINT = "Puede que una criatura rara no esté cuando llegues (alguien fue más rápido) - vuelve más tarde. Raro de élite: lleva a un amigo.",
	FRARE_EMPTY = "MH no conoce ninguna criatura rara así para tu bando.",
	FRARE_ARROW_FMT = "flecha de criatura rara puesta en %s (%s, %s).",
	FRARE_WHY_SET = "Una de las tres criaturas raras de Los Baldíos para el conjunto La bendición de Kalimdor (Humar, Velocrín, Takk).",
	FRARE_WHY_MAUL = "Encima de La Marra, en La Masacre: suelta un abalorio de +15 a resistencia que inicia \"Brawl at the Maul\".",
	FRARE_WHY_5797 = "Va con otros tres Outrunners - lleva un grupo. Suelta un Pergamino rúnico que inicia una misión.",
	FRARE_WHY_1844 = "Suelta Diseño: guardia de Escarcha (Herrería 300, Maestro forjador de espadas).",
	FRARE_WHY_2447 = "Puede soltar la Marca del Vuelo Rojo, un abalorio con un escudo de fuego.",
	FRARE_WHY_8206 = "Puede soltar Vientos de Tanaris, un abalorio que ralentiza a los enemigos.",
	FRARE_WHY_10644 = "Suelta el Silbato de lobo: llama a un lobo que te ayuda.",
	-- 1 Dec 2026: Herbalism = "Herboristería" on esMX (esES "Botánica"); SkillLine 182, DB2 wowf 1.60.1.71139 esMX.
	NEWC_GATHER_BODY = "Tienes Herboristería o Minería. Midnight Helper puede recordar cada lugar donde recoges una hierba o extraes una veta, y así crear tu propia colección de puntos de recolección. Los ves como puntitos en el mapa del mundo y el minimapa, y la ruta de recolección en /mh skillup los usa. Con una actualización se añaden puntos de otros jugadores; nunca se quita nada tuyo.\nDesactivado = MH no recuerda nada nuevo y no muestra puntos (la ruta sigue usando los puntos ya conocidos). Puedes cambiarlo más tarde en %s.",
	-- 11 Dec 2026, welcome back: dungeon = "calabozo" on esMX (esES "mazmorra"), same as SET_FOREVER_QDB_DESC above.
	FWB_SW_DESC = "Tras 2 horas o más sin jugar con este personaje: una línea en el chat con cuánto tiempo has estado fuera, dónde estás, qué misiones están a medias o listas para entregar, tu bonificación de descansado y qué hacer ahora. La misma línea se queda 15 minutos en \"Haz esto ahora\". Nunca una ventana, y nunca en combate ni en un calabozo: entonces espera.",
	-- 11 Dec 2026, stuck on a quest: dungeon = "calabozo" on esMX (esES "mazmorra"), same as FWB_SW_DESC above.
	FSTUCK_SW_DESC = "Si una misión de tu registro no avanza en 20 minutos de juego, \"Haz esto ahora\" te ofrece ayuda una vez para esa misión: qué pide y el lugar más cercano al que ir. Nunca en combate, en un calabozo ni si estás muerto. Desactivado: aún puedes abrir \"¿Atascado en una misión?\" en la lista Herramientas.",
	-- 11 Dec 2026, pull light: rare = "rara" on esMX (esES "poco común"), same as FRARE_* above (MAP_LEGEND_RARE "Rara").
	FPULL_R_RARE = "Criatura rara: algo más fuerte que un monstruo normal.",
	FPULL_SW_DESC = "Fuera de combate, cuando tu objetivo es un monstruo: una luz pequeña encima de su placa de nombre (si no se ve ninguna placa de nombre: sobre tu marco de objetivo). Verde = fácil, naranja = cuidado, rojo = arriesgado. Pasa el ratón por encima para ver por qué: el nivel, élite o rara, otros enemigos cerca de ti, tu salud y tu maná. No aparece si la propia comprobación de pull de Scoutkin está activada.",
	-- 21 Dec 2026, role tips portion 2: dungeon = "calabozo" on esMX (esES "mazmorra"), same as FWB_SW_DESC above.
	FDG_DM_7_RT = "Saca a %s del barco hacia la salida del calabozo, lejos de los élites de la cubierta inferior.",
	-- 21 Dec 2026, role tips portion 10: dungeon = "calabozo" on esMX (esES "mazmorra"), same as FDG_DM_7_RT above.
	FDG_SCHOLO_1_RD = "Mantente lejos de las ventanas: su empujón puede lanzarte fuera del calabozo.",
}) do
	es[k] = v
end
