local _, ns = ...

--[[
	ForeverHardcoreTexts.lua — what the "How do I play" class texts say differently on a Hardcore realm (30 Dec 2026).

	Per language: { "piece of the normal text", "what stands there on Hardcore" }. ForeverHardcore.lua swaps them once,
	only when the client says the character is Hardcore; on a normal realm nothing here is used. Every first piece must be
	in that language's text file exactly once (tools/lint_addon.py [38] checks it), so after a change in a class text the
	lint says which line here must follow. Plain double-quoted strings, no escapes: the lint reads this file as text.

	The word for Hardcore = what that client says (GlobalStrings, Forever 1.60.1.71619, HARDCORE_REALM_NAME and the lines
	around it): Hardcore; frFR Extrême; esMX Extremo; ruRU героический режим.
	Rules: Blizzard's Hardcore post of 16 Dec 2026 (death is final, no spell brings you back). That Divine Intervention
	counts as such a death is DERIVED, not said there. Translations by the build chat, not read by a native speaker.
]]

if not ns.IS_FOREVER then
	return
end

ns.FOREVER_HARDCORE_TEXTS = {
	enUS = {
		{ "Redemption (from a quest) on F3 (brings a dead friend back; not in a fight; costs a lot of mana).",
			"Redemption (from a quest): of no use on Hardcore, because dead stays dead. MH gives it no key." },
		{ "Divine Intervention: in a fight, **F3** casts this one instead of Redemption. Careful: you die yourself. The friend you pick cannot be hurt for 3 minutes, but cannot do anything either. It costs a Symbol of Divinity; cooldown 1 hour.",
			"Divine Intervention: do not cast it on Hardcore. You die yourself, and dead stays dead. MH gives it no key." },
		{ "Then Redemption (**F3**, from a quest) at 12, Blessing of Wisdom",
			"Then Blessing of Wisdom" },
		{ "Divine Intervention (**F3** in a fight: you die yourself).",
			"Divine Intervention: do not cast it on Hardcore, you die yourself (MH gives it no key)." },
		{ "Pressing **F3** in a fight by accident. Then it casts Divine Intervention, and you die yourself. Outside a fight **F3** is Redemption.",
			"Casting Divine Intervention. You die yourself, and on Hardcore dead stays dead. MH gives it no key." },
	},
	nlNL = {
		{ "Redemption (uit een quest) op F3 (brengt een dode vriend terug; niet in een gevecht; kost veel mana).",
			"Redemption (uit een quest): op Hardcore heb je er niets aan, want dood blijft dood. MH geeft hem geen toets." },
		{ "Divine Intervention: in een gevecht cast **F3** deze in plaats van Redemption. Let op: je gaat zelf dood. De vriend die je kiest kan 3 minuten lang door niets geraakt worden, maar kan ook zelf niets doen. Hij kost een Symbol of Divinity; cooldown 1 uur.",
			"Divine Intervention: cast deze niet op Hardcore. Je gaat zelf dood, en dood blijft dood. MH geeft hem geen toets." },
		{ "Daarna Redemption (**F3**, uit een quest) op 12, Blessing of Wisdom",
			"Daarna Blessing of Wisdom" },
		{ "Divine Intervention (**F3** in een gevecht: je gaat zelf dood).",
			"Divine Intervention: cast deze niet op Hardcore, je gaat zelf dood (MH geeft hem geen toets)." },
		{ "Per ongeluk **F3** indrukken in een gevecht. Dan cast hij Divine Intervention, en ga je zelf dood. Buiten een gevecht is **F3** Redemption.",
			"Divine Intervention casten. Je gaat zelf dood, en op Hardcore blijft dood dood. MH geeft hem geen toets." },
	},
	deDE = {
		{ "Erlösung (aus einer Quest) auf F3 (holt einen toten Freund zurück; nicht im Kampf; kostet viel Mana).",
			"Erlösung (aus einer Quest): in Hardcore nutzlos, denn tot bleibt tot. MH gibt ihr keine Taste." },
		{ "Göttliches Eingreifen: Im Kampf wirkt **F3** dieses statt Erlösung. Achtung: Du stirbst dabei selbst. Der Freund, den du wählst, kann 3 Minuten lang keinen Schaden nehmen, aber auch nichts tun. Es kostet ein Symbol der Offenbarung; Abklingzeit 1 Stunde.",
			"Göttliches Eingreifen: Wirke es in Hardcore nicht. Du stirbst dabei selbst, und tot bleibt tot. MH gibt ihm keine Taste." },
		{ "Danach Erlösung (**F3**, aus einer Quest) mit 12, Segen der Weisheit",
			"Danach Segen der Weisheit" },
		{ "Göttliches Eingreifen (**F3** im Kampf: Du stirbst dabei selbst).",
			"Göttliches Eingreifen: Wirke es in Hardcore nicht, du stirbst dabei selbst (MH gibt ihm keine Taste)." },
		{ "Im Kampf aus Versehen **F3** drücken. Dann wirkt es Göttliches Eingreifen, und du stirbst selbst. Außerhalb eines Kampfes ist **F3** Erlösung.",
			"Göttliches Eingreifen wirken. Du stirbst selbst, und in Hardcore bleibt tot tot. MH gibt ihm keine Taste." },
	},
	frFR = {
		{ "Rédemption (via une quête) sur F3 (ramène un ami mort ; pas en combat ; coûte beaucoup de mana).",
			"Rédemption (via une quête) : inutile en Extrême, car la mort est définitive. MH ne lui donne pas de touche." },
		{ "Intervention divine : en combat, **F3** lance celle-ci au lieu de Rédemption. Attention : tu meurs toi-même. L'ami que tu choisis ne peut pas être blessé pendant 3 minutes, mais ne peut rien faire non plus. Elle coûte un Symbole de divinité ; cooldown 1 heure.",
			"Intervention divine : ne la lance pas en Extrême. Tu meurs toi-même, et la mort est définitive. MH ne lui donne pas de touche." },
		{ "Puis Rédemption (**F3**, via une quête) au 12, Bénédiction de sagesse",
			"Puis Bénédiction de sagesse" },
		{ "Intervention divine (**F3** en combat : tu meurs toi-même).",
			"Intervention divine : ne la lance pas en Extrême, tu meurs toi-même (MH ne lui donne pas de touche)." },
		{ "Appuyer sur **F3** en combat par erreur. Elle lance alors Intervention divine, et tu meurs toi-même. Hors combat, **F3** est Rédemption.",
			"Lancer Intervention divine. Tu meurs toi-même, et en Extrême la mort est définitive. MH ne lui donne pas de touche." },
	},
	esES = {
		{ "Redención (de una misión) en F3 (trae de vuelta a un amigo muerto; no en combate; cuesta mucho maná).",
			"Redención (de una misión): no sirve en Hardcore, porque la muerte es definitiva. MH no le da ninguna tecla." },
		{ "Intervención divina: en combate, **F3** lanza este en lugar de Redención. Cuidado: mueres tú. El amigo que eliges no puede recibir daño durante 3 minutos, pero tampoco puede hacer nada. Cuesta un Símbolo de Divinidad; reutilización de 1 hora.",
			"Intervención divina: no la lances en Hardcore. Mueres tú, y la muerte es definitiva. MH no le da ninguna tecla." },
		{ "Luego Redención (**F3**, de una misión) en el 12, Bendición de Sabiduría",
			"Luego Bendición de Sabiduría" },
		{ "Intervención divina (**F3** en combate: mueres tú).",
			"Intervención divina: no la lances en Hardcore, mueres tú (MH no le da ninguna tecla)." },
		{ "Pulsar **F3** en combate sin querer. Entonces lanza Intervención divina, y mueres tú. Fuera de combate, **F3** es Redención.",
			"Lanzar Intervención divina. Mueres tú, y en Hardcore la muerte es definitiva. MH no le da ninguna tecla." },
	},
	esMX = {
		{ "Redención (de una misión) en F3 (trae de vuelta a un amigo muerto; no en combate; cuesta mucho maná).",
			"Redención (de una misión): no sirve en el modo Extremo, porque la muerte es definitiva. MH no le da ninguna tecla." },
		{ "Intervención divina: en combate, **F3** lanza este en lugar de Redención. Cuidado: mueres tú. El amigo que eliges no puede recibir daño durante 3 minutos, pero tampoco puede hacer nada. Cuesta un Símbolo de divinidad; reutilización de 1 hora.",
			"Intervención divina: no la lances en el modo Extremo. Mueres tú, y la muerte es definitiva. MH no le da ninguna tecla." },
		{ "Luego Redención (**F3**, de una misión) en el 12, Bendición de sabiduría",
			"Luego Bendición de sabiduría" },
		{ "Intervención divina (**F3** en combate: mueres tú).",
			"Intervención divina: no la lances en el modo Extremo, mueres tú (MH no le da ninguna tecla)." },
		{ "Pulsar **F3** en combate sin querer. Entonces lanza Intervención divina, y mueres tú. Fuera de combate, **F3** es Redención.",
			"Lanzar Intervención divina. Mueres tú, y en el modo Extremo la muerte es definitiva. MH no le da ninguna tecla." },
	},
	ptBR = {
		{ "Redenção (de uma missão) no F3 (traz um amigo morto de volta; não em combate; custa muita mana).",
			"Redenção (de uma missão): não serve para nada no Hardcore, porque a morte é definitiva. O MH não dá nenhuma tecla a ela." },
		{ "Intervenção Divina: em combate, o **F3** lança esta em vez de Redenção. Cuidado: você mesmo morre. O amigo que você escolhe não pode ser ferido por 3 minutos, mas também não pode fazer nada. Custa um Símbolo da Divindade; recarga de 1 hora.",
			"Intervenção Divina: não a lance no Hardcore. Você mesmo morre, e a morte é definitiva. O MH não dá nenhuma tecla a ela." },
		{ "Depois Redenção (**F3**, de uma missão) no 12, Bênção de Sabedoria",
			"Depois Bênção de Sabedoria" },
		{ "Intervenção Divina (**F3** em combate: você mesmo morre).",
			"Intervenção Divina: não a lance no Hardcore, você mesmo morre (o MH não dá nenhuma tecla a ela)." },
		{ "Apertar **F3** em combate sem querer. Aí ele lança Intervenção Divina, e você mesmo morre. Fora de combate, **F3** é Redenção.",
			"Lançar Intervenção Divina. Você mesmo morre, e no Hardcore a morte é definitiva. O MH não dá nenhuma tecla a ela." },
	},
	ruRU = {
		{ "Искупление (из задания) на F3 (возвращает к жизни погибшего союзника; не в бою; стоит много маны).",
			"Искупление (из задания): в героическом режиме бесполезно, ведь смерть окончательна. MH не дает ему клавишу." },
		{ "Божественное вмешательство: в бою **F3** применяет его вместо заклинания Искупление. Осторожно: вы сами погибаете. Выбранному союзнику 3 минуты ничто не может навредить, но и сам он ничего не может делать. Оно расходует Знак божественности; время восстановления 1 час.",
			"Божественное вмешательство: не применяйте его в героическом режиме. Вы сами погибаете, и смерть окончательна. MH не дает ему клавишу." },
		{ "Затем Искупление (**F3**, из задания) на 12, Благословение мудрости",
			"Затем Благословение мудрости" },
		{ "Божественное вмешательство (**F3** в бою: вы сами погибаете).",
			"Божественное вмешательство: не применяйте его в героическом режиме, вы сами погибаете (MH не дает ему клавишу)." },
		{ "Случайно нажать **F3** в бою. Тогда применяется Божественное вмешательство, и вы сами погибаете. Вне боя **F3** – это Искупление.",
			"Применить Божественное вмешательство. Вы сами погибаете, а в героическом режиме смерть окончательна. MH не дает ему клавишу." },
	},
}
