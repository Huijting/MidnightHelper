local _, ns = ...

--[[
	LevelUpFireworks.lua — a short burst of stars when you level up. Midnight and WoW Forever.

	Rob, 16 Nov 2026 (via sparring), after seeing another addon's level-up effect in Forever: "ja dat wil ik, dat
	vuurwerk, evt met geluid 🙂". Our own version: nothing taken from that addon (licence not measured).
	- Picture: Blizzard's own Interface\Cooldown\star4 (GEMETEN in Forever ManifestInterfaceData 1.60.1.70938, FileDataID
	  131010; retail has it too), coloured, three bursts, ~2.5 s. No mouse, nothing to click away, fades by itself.
	- No sound at a level-up (the New Year show at the bottom does have one, 28 Dec 2026). The first version played SOUNDKIT.UI_EPICLOOT_TOAST; Rob, the same night: "het geluid is een tik, maar wow
	  zelf geeft natuurlijk al een DING geluid dus geluid is niet nodig en mag weg". Sound and its switch removed.
	- Players choose: one switch, ON by default (Settings, and /mh fireworks on|off).
	- Not in a fight and not in an instance: then it waits until both are over (Calm.lua, 6 Dec 2026, /mh calm).
	- Midnight at max level: the "You are 90" popup comes 3 s after the level-up (MaxLevelWelcome.lua), so the
	  fireworks are over first.
	/mh fireworks        the switches and what happened at the last level-up (silence rule, CLAUDE.md)
	/mh fireworks test   the fireworks now, as at a level-up
]]

local STAR = "Interface\\Cooldown\\star4"
local COLORS = {
	{ 1, 0.82, 0.25 }, -- gold
	{ 0.45, 0.85, 1 }, -- light blue
	{ 1, 0.45, 0.75 }, -- pink
	{ 0.55, 1, 0.45 }, -- green
}
local STARS_PER_BURST = 12
local BURSTS = { { x = 0, y = 120, t = 0 }, { x = -180, y = 200, t = 0.45 }, { x = 170, y = 190, t = 0.9 } }

local last = "none yet this session"

local function FireworksOn()
	return not (ns.db and ns.db.levelUpFireworks == false)
end

local holder
local stars = {}

local function Holder()
	if holder then
		return holder
	end
	holder = CreateFrame("Frame", nil, UIParent)
	holder:SetAllPoints(UIParent)
	holder:SetFrameStrata("HIGH")
	holder:EnableMouse(false)
	if holder.SetMouseClickEnabled then
		holder:SetMouseClickEnabled(false)
	end
	return holder
end

--- One star: flies from the burst centre outwards, grows a little and fades.
local function Star(i)
	local s = stars[i]
	if s then
		return s
	end
	local h = Holder()
	local t = h:CreateTexture(nil, "OVERLAY")
	t:SetTexture(STAR)
	t:SetBlendMode("ADD")
	t:SetSize(28, 28)
	t:SetAlpha(0)
	local g = t:CreateAnimationGroup()
	g.move = g:CreateAnimation("Translation")
	g.move:SetDuration(1.1)
	g.move:SetSmoothing("OUT")
	g.scale = g:CreateAnimation("Scale")
	g.scale:SetDuration(1.1)
	if g.scale.SetScaleFrom then
		g.scale:SetScaleFrom(0.4, 0.4)
		g.scale:SetScaleTo(1.3, 1.3)
	else
		g.scale:SetScale(3, 3)
	end
	g.fadeIn = g:CreateAnimation("Alpha")
	g.fadeIn:SetFromAlpha(0)
	g.fadeIn:SetToAlpha(1)
	g.fadeIn:SetDuration(0.12)
	g.fadeOut = g:CreateAnimation("Alpha")
	g.fadeOut:SetFromAlpha(1)
	g.fadeOut:SetToAlpha(0)
	g.fadeOut:SetStartDelay(0.55)
	g.fadeOut:SetDuration(0.55)
	g:SetScript("OnFinished", function()
		t:SetAlpha(0)
	end)
	t.anim = g
	stars[i] = t
	return t
end

local function Burst(b, colour, firstIndex)
	for k = 1, STARS_PER_BURST do
		local t = Star(firstIndex + k)
		local angle = (k / STARS_PER_BURST) * 2 * math.pi + (math.random() * 0.3)
		local dist = 90 + math.random() * 50
		t:ClearAllPoints()
		t:SetPoint("CENTER", Holder(), "CENTER", b.x, b.y)
		t:SetVertexColor(colour[1], colour[2], colour[3])
		t.anim.move:SetOffset(math.cos(angle) * dist, math.sin(angle) * dist)
		t.anim:Stop()
		t:SetAlpha(1)
		t.anim:Play()
	end
end

local function Play()
	Holder():Show()
	for i, b in ipairs(BURSTS) do
		local colour = COLORS[((i - 1) % #COLORS) + 1]
		local first = (i - 1) * STARS_PER_BURST
		if C_Timer and C_Timer.After and b.t > 0 then
			C_Timer.After(b.t, function()
				Burst(b, colour, first)
			end)
		else
			Burst(b, colour, first)
		end
	end
end

local ev = CreateFrame("Frame")
ev:RegisterEvent("PLAYER_LEVEL_UP")
ev:SetScript("OnEvent", function(_, _, newLevel)
	ns.FireFireworks(("level %s"):format(tostring(newLevel)))
end)

--- The one door for every burst (6 Dec 2026: also the Cozy Sleeping Bag chain, ForeverClassQuests.lua): the switch,
--- and the wait (Calm.lua, same day; Samtat on Discord, Rob: "doe maar A"): in a fight or an instance it waits until
--- both are over and then plays once. This replaced the old "wait up to 60 s for the end of a fight". `why` goes into
--- /mh fireworks.
function ns.FireFireworks(why)
	why = tostring(why or "?")
	if not FireworksOn() then
		last = why .. ": fireworks are off"
		return
	end
	local function Go()
		last = why .. ": shown"
		Play()
	end
	if ns.WhenCalm then
		if not ns.WhenCalm("fireworks", Go, why) then
			local _, reason = ns.IsCalm()
			last = why .. ": waiting (" .. tostring(reason) .. "), see /mh calm"
		end
	else
		Go()
	end
end

--- 20 Dec 2026: the New Year fireworks (WinterTheme.lua): `rounds` times the same three bursts, 2.8 s apart. NOT behind
--- the level-up switch (that one is about level-ups; the countdown has its own switch) and NOT through the calm wait
--- here: the caller (WinterTheme Celebrate) already went through ns.WhenCalm.
--- 28 Dec 2026 (Rob via Sparring 28-12: "Bij het vuurwerk kunnen we daar ook echt vuurwerkgeluid hebben"): one bang per
--- round, with its first burst. Only here, never in Play(): a level-up stays silent (Rob, 16 Nov). SoundKit 9983 = the
--- game's own six g_fireworkboomgeneral files, one at random; GEMETEN in SoundKit and SoundKitEntry of both games (12.1.7.71586
--- and 1.60.1.71619): same files, volume 0.69. On the SFX channel, so with the game's sound effects off you hear nothing.
local BANG = 9983
local bangs, bangsPlayed, bangWhy = 0, 0, nil

local function Bang()
	bangs = bangs + 1
	if not PlaySound then
		bangWhy = "no PlaySound in this client"
		return
	end
	local ok, willPlay = pcall(PlaySound, BANG, "SFX")
	if ok and willPlay then
		bangsPlayed = bangsPlayed + 1
	else
		bangWhy = ok and "the game did not play it (sound or sound effects off?)" or ("error: " .. tostring(willPlay))
	end
end

function ns.PlayFireworksShow(rounds)
	rounds = math.max(1, math.min(5, tonumber(rounds) or 1))
	bangs, bangsPlayed, bangWhy = 0, 0, nil
	local function Round()
		Play()
		Bang()
	end
	for r = 1, rounds do
		if r == 1 or not (C_Timer and C_Timer.After) then
			Round()
		else
			C_Timer.After((r - 1) * 2.8, Round)
		end
	end
end

--- /mh xmas: which sound, and what the game said about it in the last show.
function ns.FireworksSoundReport()
	local s = ("SoundKit %d (firework boom), one per round, SFX channel"):format(BANG)
	if bangs == 0 then
		return s .. "; not asked for yet this session"
	end
	return s .. ("; last show: %d asked, %d played by the game%s"):format(bangs, bangsPlayed, bangWhy and (", " .. bangWhy) or "")
end

--- Settings (SettingsDefs.lua) and /mh fireworks.
function ns.IsLevelUpFireworksOn()
	return FireworksOn()
end
function ns.SetLevelUpFireworks(on)
	if ns.db then
		ns.db.levelUpFireworks = on and true or false
	end
end
function ns.HandleFireworksCommand(arg)
	arg = (arg or ""):lower()
	local P = "|cffffcc00Midnight Helper:|r "
	if arg == "test" then
		Play()
		print(P .. "fireworks test")
		return
	elseif arg == "on" or arg == "off" then
		ns.SetLevelUpFireworks(arg == "on")
	end
	print(P .. ("level-up fireworks: %s. Last burst: %s. /mh fireworks test = see it."):format(
		FireworksOn() and "on" or "off", last))
end
