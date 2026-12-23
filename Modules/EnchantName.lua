local _, ns = ...

--[[
	EnchantName.lua — the short name of an enchant, without the slot, in every client language (23 Dec 2026).

	Used by GearEnchantCheck.lua (Midnight) and ForeverEnchantCheck.lua (WoW Forever); both print the slot in front.
	Found by the site chat, via Sparring: both files kept what follows the last " - ", which is only right where the
	client puts the slot first. In ptBR the slot comes LAST ("Encantamento da Maestria Arcana - Arma").

	MEASURED 23 Dec 2026, wago DB2 per language: SpellItemEnchantment (retail 12.1.7.71586) and SpellName (Forever
	1.60.1.71619), every name that is "Enchant X - Y" in English:
	  enUS  Enchant Weapon - Arcane Mastery        deDE  Waffe - Arkane Meisterschaft
	  frFR  Enchantement d’arme – maîtrise des arcanes (en dash); Forever: Ench. d'arme (Frappe supérieure)
	  es/MX Encantar arma: Maestría Arcana         itIT  Incantamento Arma - Maestria Arcana
	  ptBR  Encantamento da Maestria Arcana - Arma (Forever: " - " and " – " mixed)
	  ruRU  Чары для оружия – чародейская искусность; Forever: "Чары для наручей: ..." and " - "
	Forever leaves five two-handed enchants in English in fr/es/pt/ru, so the English shape is tried first everywhere.
	The client language decides (GetLocale), not the MH pack: the name comes from the client.
]]

local DASHES = { "\194\160– ", " – ", " - " }
local DASHES_COLON = { "\194\160– ", " – ", " - ", ": " }

--- Position of the first (or last) separator in s: start, end. nil when there is none.
local function FindSep(s, seps, last)
	local bs, be
	for _, sep in ipairs(seps) do
		local from = 1
		while true do
			local a, b = s:find(sep, from, true)
			if not a then
				break
			end
			if not bs or (last and a > bs) or (not last and a < bs) then
				bs, be = a, b
			end
			if not last then
				break
			end
			from = b + 1
		end
	end
	return bs, be
end

local function After(s, seps)
	local _, e = FindSep(s, seps, false)
	return e and s:sub(e + 1) or nil
end

local function Spanish(s)
	s = s:gsub("^Fórmula: ", "") -- one esMX name in Forever: "Fórmula: encantar arma 2M: gran inquisidor"
	return s:find("^[Ee]ncantar ") and After(s, DASHES_COLON) or nil
end

local SHORT = {
	deDE = function(s)
		return After(s, DASHES)
	end,
	frFR = function(s)
		if not s:find("^Ench") then
			return nil
		end
		return s:match("%((.+)%)$") or After(s, DASHES)
	end,
	esES = Spanish,
	esMX = Spanish,
	itIT = function(s)
		return s:find("^Incantamento ") and After(s, DASHES) or nil
	end,
	ptBR = function(s)
		if not s:find("^Encantamento ") then
			return nil
		end
		local a = FindSep(s, DASHES, true)
		if not a then
			return nil
		end
		-- "Encantamento da Maestria Arcana" -> "Maestria Arcana". "Encantamento Reduzido de Vigor" keeps its word:
		-- without it, "Reduzido de Vigor" is no Portuguese.
		local front = s:sub(1, a - 1)
		return front:match("^Encantamento d[aeo]s? (.+)$") or front
	end,
	ruRU = function(s)
		s = s:gsub("^Формула: ", "") -- one Forever name: "Формула: зачаровывание щита: малый блок"
		if s:find("^Чары для ") or s:find("^Зачарование ") or s:find("^зачаровывание ") then
			return After(s, DASHES_COLON)
		end
		return nil
	end,
}

--- "Enchant Weapon - Arcane Mastery" -> "Arcane Mastery", in the client's language. A name that is not of that shape
--- (an armor kit, a rune, stats) comes back whole.
function ns.EnchantShortName(name)
	if type(name) ~= "string" then
		return nil
	end
	local short = name:match("^Enchant .- %- (.+)$")
	if not short then
		local fn = SHORT[(GetLocale and GetLocale()) or "enUS"]
		short = fn and fn(name)
	end
	return (short and short ~= "") and short or name
end
