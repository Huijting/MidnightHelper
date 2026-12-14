local _, ns = ...

--[[
	PickupUpgrade.lua — "you just picked up an upgrade", on the screen (step d; Rob, 11 Nov 2026: "Ja, allebei").

	Rob: at low level you run around and things land in your bags by themselves; now you keep the bags open to see if an
	upgrade came in. So when a piece of gear ENTERS your bags and is clearly better than what you wear, a short notice
	says so (ns.ShowBriefNotice: fades by itself, draggable, Shift+scroll) and one line goes to chat as a record.

	How "entered" is seen: on BAG_UPDATE_DELAYED the item links in your bags are counted and compared with the last
	count. A link whose count went up is new. Not announced: the first count after login (that is what you already had),
	anything while a vendor or the bank is open (bought or moved on purpose), and a link you were wearing a moment ago
	(you took it off).
	The verdict, per game:
	  Forever   ns.ForeverGearTipText (ForeverQuestHint.lua): your class's main stats, Stamina, armor. Same as the green
	            tooltip line and the quest-reward hint, so all three say the same thing.
	  Midnight  ns.GetLootUpgradeInfo (VaultAdvisor.lua): item level + secondary stats with your spec's weights. Coarser,
	            and it needs a spec. Only a CLEAR upgrade counts: higher item level AND a better score.
	  Both      an item whose tooltip has a red line (you cannot wear or use it, or not yet) is skipped.
	In a fight the notice waits until the fight ends. /mh pickup [on|off] is the switch and prints the last decision.
]]

local PREFIX = "|cffffcc00Midnight Helper:|r "
local counts -- link -> how many; nil until the first count after login
local worn = {} -- links you wore at the last count
local pending = {} -- links waiting for item data, -> tries
local queued = {} -- notices that waited for the end of a fight
local last = "nothing picked up yet"
-- 16 Nov 2026 (Rob via sparring: crafted leather/blacksmithing items gave no notice, and /mh pickup only showed a
-- Skinning Knife): one `last` can be overwritten by the next item, so the cause could not be measured. Now the last 10
-- decisions are kept, EVERY bag increase (gear or not) and every skipped recount, with the time.
local history = {}
local function Note(text)
	last = text
	table.insert(history, 1, (date and date("%H:%M:%S") or "") .. " " .. text)
	if #history > 10 then
		history[11] = nil
	end
end

--[[ 10 Dec 2026 — the upgrade WINDOW (Forever). Rob via Sparring 10-12, about the wear icon in Do this now, verbatim:
	"Ik vind dit erg klein en bijna niet te zien. … Is het idee om een los venster te maken op het moment dat we upgrades
	hebben om aan te trekken? Uiteraard wil de user dan weer beslissen: willen we dit wel, of willen we dit niet doen?"
	and on the design: "doe er nu maar in, daarna een release". So three modes: "window" (Forever's default), "notice" (the
	short notice as before) and "off". ns.db.pickupMode holds "notice" or nil; ns.db.pickupUpgrade == false stays "off",
	so the old switch and /mh pickup on|off keep working. Midnight has no window (no wear icon, no wear-by-link there):
	its "window" falls back to the notice. The Do this now line stays as it is. ]]
local function Mode()
	if ns.db and ns.db.pickupUpgrade == false then
		return "off"
	end
	if ns.IS_FOREVER and not (ns.db and ns.db.pickupMode == "notice") then
		return "window"
	end
	return "notice"
end

function ns.GetPickupMode()
	return Mode()
end

function ns.SetPickupMode(m)
	ns.db = ns.db or {}
	if m == "off" then
		ns.db.pickupUpgrade = false
	else
		ns.db.pickupUpgrade = nil
		ns.db.pickupMode = (m == "notice") and "notice" or nil
	end
end

local function Enabled()
	return Mode() ~= "off"
end

local function Open(frameName)
	local f = _G[frameName]
	return f and f.IsShown and f:IsShown()
end

local function BagCounts()
	local out = {}
	if not (C_Container and C_Container.GetContainerNumSlots and C_Container.GetContainerItemLink) then
		return nil
	end
	for bag = 0, (NUM_BAG_SLOTS or 4) do
		local ok, n = pcall(C_Container.GetContainerNumSlots, bag)
		for slot = 1, (ok and n or 0) do
			local okL, link = pcall(C_Container.GetContainerItemLink, bag, slot)
			if okL and type(link) == "string" and not (issecretvalue and issecretvalue(link)) then
				local info = C_Container.GetContainerItemInfo and C_Container.GetContainerItemInfo(bag, slot)
				local stack = (type(info) == "table" and tonumber(info.stackCount)) or 1
				out[link] = (out[link] or 0) + stack
			end
		end
	end
	return out
end

local function WornLinks()
	local out = {}
	for slot = 1, 19 do
		local link = GetInventoryItemLink and GetInventoryItemLink("player", slot)
		if link then
			out[link] = true
		end
	end
	return out
end

local function IsGear(link)
	local fn = (C_Item and C_Item.GetItemInfoInstant) or GetItemInfoInstant
	if not fn then
		return false
	end
	local ok, _, _, _, equipLoc = pcall(fn, link)
	return ok and type(equipLoc) == "string" and equipLoc ~= "" and equipLoc ~= "INVTYPE_BAG"
		and equipLoc ~= "INVTYPE_NON_EQUIP_IGNORE" and equipLoc ~= "INVTYPE_AMMO" and equipLoc ~= "INVTYPE_QUIVER"
end

local function IsRed(c)
	return type(c) == "table" and type(c.r) == "number" and not (issecretvalue and issecretvalue(c.r))
		and c.r > 0.95 and (c.g or 1) < 0.35 and (c.b or 1) < 0.35
end

--- true = a red line (cannot use/wear), false = none, nil = the tooltip data is not there yet.
local function CannotUse(link)
	if not (C_TooltipInfo and C_TooltipInfo.GetHyperlink) then
		return false -- cannot look: let the verdict decide
	end
	local ok, data = pcall(C_TooltipInfo.GetHyperlink, link)
	if not ok or type(data) ~= "table" or type(data.lines) ~= "table" or #data.lines == 0 then
		return nil
	end
	for _, line in ipairs(data.lines) do
		if IsRed(line.leftColor) or IsRed(line.rightColor) then
			return true
		end
	end
	return false
end

local function ItemName(link)
	local fn = (C_Item and C_Item.GetItemInfo) or GetItemInfo
	local ok, name = pcall(fn, link)
	return ok and name or nil
end

--- The notice text for this link, or nil plus why not; "wait" = the item data has not arrived yet.
local function Verdict(link)
	if not ItemName(link) then
		return nil, "wait"
	end
	local red = CannotUse(link)
	if red == nil then
		return nil, "wait"
	elseif red then
		return nil, "red line in the tooltip: you cannot use or wear it (yet)"
	end
	if ns.IS_FOREVER then
		if not ns.ForeverGearTipText then
			return nil, "Forever gear check not loaded"
		end
		local text, why, gains, reason, _, lose = ns.ForeverGearTipText(link)
		if not text then
			return nil, why
		end
		return ns:L("PICKUP_FMT"):format(link, ns:L("PICKUP_DETAIL_FMT"):format(gains, reason) .. (lose or "")), nil,
			{ link = link, gains = gains, reason = reason, lose = lose }
	end
	if not ns.GetLootUpgradeInfo then
		return nil, "Midnight gear check not loaded"
	end
	local info = ns.GetLootUpgradeInfo(link)
	if not info then
		return nil, "no verdict (no spec yet, nothing worn in that slot, or no item level)"
	end
	if not ((info.ilvlDelta or 0) > 0 and (info.scoreDelta or 0) > 0) then
		return nil, ("not a clear upgrade (item level %+d, score %+.1f)"):format(info.ilvlDelta or 0, info.scoreDelta or 0)
	end
	return ns:L("PICKUP_FMT"):format(link, ns:L("PICKUP_MIDNIGHT_FMT"):format(info.newIlvl or 0, info.ilvlDelta,
		info.equippedName or "?"))
end

--[[ The window (Forever, mode "window"). One item at a time; more upgrades wait in winQueue and come after you chose.
	Before an item is shown it is checked again (still in your bags, still better than what you NOW wear, not skipped):
	wearing the first can make the second no upgrade any more. [Wear it] / [Not this one] go through ForeverWear.lua's
	own door (ns.ForeverWearByLink / ns.ForeverWearSkipLink), so the window and Do this now always agree. ]]
local WIN_W = 320
local win
local winQueue = {}
local winWhy = "not shown yet"

local function WearIconPath()
	return ns.FOREVER_WEAR_ICON or "Interface\\Icons\\INV_Chest_Chain"
end

local ShowNextInWindow -- forward

local function StillUpgrade(info)
	if ns.ForeverWearIsSkipped and ns.ForeverWearIsSkipped(info.link) then
		return nil, "you clicked Not this one for it"
	end
	local bags = BagCounts()
	if not (bags and bags[info.link]) then
		return nil, "no longer in your bags"
	end
	if info.test then
		return info
	end
	local text, why, gains, reason, _, lose = ns.ForeverGearTipText(info.link)
	if not text then
		return nil, "no longer an upgrade: " .. tostring(why)
	end
	return { link = info.link, gains = gains, reason = reason, lose = lose }
end

local function SetCombatLook(f)
	local combat = InCombatLockdown and InCombatLockdown()
	f.wearTex:SetDesaturated(combat and true or false)
	f.wearTex:SetAlpha(combat and 0.5 or 1)
	f.wearLabel:SetText(combat and ("|cff9d9d9d" .. ns:L("FWEAR_COMBAT") .. "|r") or ns:L("FWEAR_BTN"))
end

local function BuildWindow()
	if win then
		return win
	end
	local Style = ns.ForeverStyle
	local f = CreateFrame("Frame", "MidnightHelperPickupWindow", UIParent, "BackdropTemplate")
	if ns.AttachSwitchOff then ns.AttachSwitchOff(f, { var = "mh_pickupMode", offValue = "off" }) end -- right-click: off
	f._mhNoDock = true -- a pop-up, not a page of the main window
	if ns.RegisterMidnightDialogPopup then
		ns.RegisterMidnightDialogPopup(f) -- Shift+scroll = size (every MH window), Escape closes
	end
	f:SetSize(WIN_W, 250)
	f:SetFrameStrata("HIGH")
	f:SetBackdrop({ bgFile = "Interface\\Buttons\\WHITE8X8", edgeFile = "Interface\\Buttons\\WHITE8X8", edgeSize = ns.EdgeSize() })
	f:SetBackdropColor(0.04, 0.04, 0.06, 0.95)
	f:SetBackdropBorderColor(0.5, 1, 0.5, 1)
	local pos = type(ns.db) == "table" and ns.db.pickupWindowPos
	if type(pos) == "table" and pos[1] then
		f:SetPoint(pos[1], UIParent, pos[2] or pos[1], pos[3] or 0, pos[4] or 0)
	else
		f:SetPoint("CENTER", UIParent, "CENTER", 0, 140)
	end
	f:EnableMouse(true)
	f:SetMovable(true)
	f:SetClampedToScreen(true)
	f:RegisterForDrag("LeftButton")
	f:SetScript("OnDragStart", f.StartMoving)
	f:SetScript("OnDragStop", function(self)
		self:StopMovingOrSizing()
		ns.db = ns.db or {}
		local p, _, rp, x, y = self:GetPoint(1)
		ns.db.pickupWindowPos = { p, rp, x, y }
	end)
	local t = Style and Style.T and Style.T() or { gold = { 1, 0.82, 0 }, text = { 1, 1, 1 }, dim = { 0.7, 0.7, 0.7 } }
	local function line(role, size, color, width)
		local fs = (Style and Style.Text) and Style.Text(f, role, size, color)
			or f:CreateFontString(nil, "OVERLAY", "GameFontNormal")
		fs._mhSkinned = true
		fs:SetJustifyH("LEFT")
		fs:SetWidth(width or (WIN_W - 24))
		return fs
	end
	f.head = line("head2", 13, t.gold)
	f.head:SetPoint("TOPLEFT", 12, -10)
	f.head:SetText(ns:L("PICKUP_WIN_HEAD"))
	-- The item: icon + name; hovering either shows the item's own tooltip.
	f.icon = f:CreateTexture(nil, "ARTWORK")
	f.icon:SetSize(36, 36)
	f.icon:SetPoint("TOPLEFT", f.head, "BOTTOMLEFT", 0, -8)
	f.name = line("head2", 14, t.text, WIN_W - 72)
	f.name:SetPoint("LEFT", f.icon, "RIGHT", 8, 0)
	f.itemHover = CreateFrame("Frame", nil, f)
	f.itemHover:SetPoint("TOPLEFT", f.icon, "TOPLEFT")
	f.itemHover:SetPoint("BOTTOMRIGHT", f.icon, "BOTTOMRIGHT", WIN_W - 72, 0)
	f.itemHover:EnableMouse(true)
	f.itemHover:SetScript("OnEnter", function(self)
		if f.info and f.info.link and GameTooltip then
			GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
			pcall(GameTooltip.SetHyperlink, GameTooltip, f.info.link)
			GameTooltip:Show()
		end
	end)
	f.itemHover:SetScript("OnLeave", function()
		if GameTooltip then
			GameTooltip:Hide()
		end
	end)
	-- The gain, big and green (the same words as the Do this now line and the tooltip: ns.ForeverGearTipText).
	f.gain = line("head2", 20, { 0.5, 1, 0.5 })
	f.gain:SetPoint("TOPLEFT", f.icon, "BOTTOMLEFT", 0, -10)
	f.reason = line("text", 12, t.dim)
	f.reason:SetPoint("TOPLEFT", f.gain, "BOTTOMLEFT", 0, -4)
	-- The wear icon BIG, as the button (Rob's 1.2), with its word under it; [Not this one] next to it.
	f.wear = CreateFrame("Button", nil, f)
	f.wear:SetSize(64, 64)
	f.wearTex = f.wear:CreateTexture(nil, "ARTWORK")
	f.wearTex:SetAllPoints()
	f.wearTex:SetTexture(WearIconPath())
	local hl = f.wear:CreateTexture(nil, "HIGHLIGHT")
	hl:SetAllPoints()
	hl:SetColorTexture(1, 1, 1, 0.15)
	f.wearLabel = line("textB", 13, { 0.5, 1, 0.5 }, 140)
	f.wearLabel:SetJustifyH("CENTER")
	f.wearLabel:SetPoint("TOP", f.wear, "BOTTOM", 0, -3)
	f.wear:SetScript("OnClick", function()
		local info = f.info
		if not info then
			return
		end
		if ns.ForeverWearByLink and ns.ForeverWearByLink(info.link) then
			winWhy = info.link .. ": you clicked Wear it"
			f.info = nil
			ShowNextInWindow()
		end
	end)
	f.wear:SetScript("OnEnter", function(self)
		if GameTooltip then
			GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
			GameTooltip:SetText(ns:L("FWEAR_BTN"), 1, 1, 1)
			if InCombatLockdown and InCombatLockdown() then
				GameTooltip:AddLine(ns:L("FWEAR_COMBAT"), 1, 0.5, 0.5, true)
			end
			GameTooltip:Show()
		end
	end)
	f.wear:SetScript("OnLeave", function()
		if GameTooltip then
			GameTooltip:Hide()
		end
	end)
	f.skip = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
	f.skip:SetSize(120, 24)
	f.skip:SetText(ns:L("FWEAR_SKIP"))
	f.skip:SetScript("OnClick", function()
		local info = f.info
		if info and ns.ForeverWearSkipLink then
			ns.ForeverWearSkipLink(info.link)
			winWhy = info.link .. ": you clicked Not this one"
		end
		f.info = nil
		ShowNextInWindow()
	end)
	f.skip:SetScript("OnEnter", function(self)
		if GameTooltip then
			GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
			GameTooltip:SetText(ns:L("FWEAR_SKIP_TIP"), 1, 1, 1, 1, true)
			GameTooltip:Show()
		end
	end)
	f.skip:SetScript("OnLeave", function()
		if GameTooltip then
			GameTooltip:Hide()
		end
	end)
	f.more = line("text", 11, t.dim)
	f.foot = line("text", 11, t.dim)
	f.foot:SetText(ns:L("PICKUP_WIN_FOOT"))
	local close = CreateFrame("Button", nil, f, "UIPanelCloseButton")
	close:SetPoint("TOPRIGHT", 2, 2)
	close:SetScale(0.8)
	-- The X closes for now: the item stays in Do this now, and in the queue nothing else is lost.
	close:HookScript("OnClick", function()
		winWhy = "closed with the X (the item stays in Do this now)"
	end)
	if Style and Style.SkinOnShow then
		Style.SkinOnShow(f)
	end
	f:HookScript("OnShow", function(self)
		self:SetBackdropBorderColor(0.5, 1, 0.5, 1)
	end)
	f:RegisterEvent("PLAYER_REGEN_DISABLED")
	f:RegisterEvent("PLAYER_REGEN_ENABLED")
	f:SetScript("OnEvent", function(self)
		if self:IsShown() then
			SetCombatLook(self)
		end
	end)
	f:Hide()
	win = f
	return f
end

--[[ 10 Dec 2026 (Rob's screenshot via Sparring 10-12: "de tekst staat niet goed onderop"): the footer sat on the bottom
	edge. Now every row hangs from the window's own top edge, one under the other, with the height each text really
	takes; the window's height = the bottom of the last row + a fixed margin. Measured twice: right away (estimate) and
	one frame after showing, from the real positions (GetTop / GetBottom), because a font string may report its wrapped
	height only once it is drawn. ]]
local PAD, BOTTOM_PAD = 12, 16

local function H(fs, min)
	local h = fs and fs.GetStringHeight and fs:GetStringHeight()
	return math.max(min or 0, (type(h) == "number" and h) or 0)
end

local function Layout(f)
	local y = -10
	local function place(obj, x, gap, h)
		y = y - (gap or 0)
		obj:ClearAllPoints()
		obj:SetPoint("TOPLEFT", f, "TOPLEFT", x or PAD, y)
		y = y - h
	end
	place(f.head, PAD, 0, H(f.head, 14))
	-- icon and name side by side; the row is as tall as the taller of the two (a long name wraps)
	local rowH = math.max(36, H(f.name, 14))
	y = y - 8
	f.icon:ClearAllPoints()
	f.icon:SetPoint("TOPLEFT", f, "TOPLEFT", PAD, y - (rowH - 36) / 2)
	f.name:ClearAllPoints()
	f.name:SetPoint("TOPLEFT", f, "TOPLEFT", PAD + 44, y - (rowH - H(f.name, 14)) / 2)
	y = y - rowH
	place(f.gain, PAD, 10, H(f.gain, 20))
	place(f.reason, PAD, 4, H(f.reason, 0))
	-- the big icon with its word under it; [Not this one] beside the icon
	y = y - 12
	f.wear:ClearAllPoints()
	f.wear:SetPoint("TOPLEFT", f, "TOPLEFT", PAD + 38, y)
	f.skip:ClearAllPoints()
	f.skip:SetPoint("LEFT", f.wear, "RIGHT", 58, 0)
	y = y - 64 - 3
	f.wearLabel:ClearAllPoints()
	f.wearLabel:SetPoint("TOP", f.wear, "BOTTOM", 0, -3)
	y = y - H(f.wearLabel, 14)
	if (f.more:GetText() or "") ~= "" then
		place(f.more, PAD, 8, H(f.more, 12))
	else
		f.more:ClearAllPoints()
		f.more:SetPoint("TOPLEFT", f, "TOPLEFT", PAD, y)
	end
	place(f.foot, PAD, 8, H(f.foot, 12))
	f:SetHeight(math.max(180, -y + BOTTOM_PAD))
end

--- The second measurement, from the real positions once the window is drawn.
local function Remeasure(f)
	if not (f and f:IsShown() and f.GetTop and f.foot.GetBottom) then
		return
	end
	Layout(f) -- the strings know their wrapped height now
	local top, bottom = f:GetTop(), f.foot:GetBottom()
	if type(top) == "number" and type(bottom) == "number" and top > bottom then
		f:SetHeight(math.max(180, (top - bottom) + BOTTOM_PAD))
	end
end

local function Fill(f, info)
	f.info = info
	local fn = (C_Item and C_Item.GetItemInfoInstant) or GetItemInfoInstant
	local icon
	if fn then
		local ok, _, _, _, _, tex = pcall(fn, info.link)
		icon = ok and tex or nil
	end
	f.icon:SetTexture(icon or "Interface\\Icons\\INV_Misc_QuestionMark")
	f.name:SetText(info.link)
	f.gain:SetText(info.gains or "?")
	local reason = info.reason and ns:L("PICKUP_WIN_OVER_FMT"):format(info.reason) or ""
	f.reason:SetText(reason .. (info.lose or "") .. (info.test and ("  |cffff8040" .. ns:L("PICKUP_WIN_TEST") .. "|r") or ""))
	f.more:SetText(#winQueue > 0 and ns:L("PICKUP_WIN_MORE_FMT"):format(#winQueue) or "")
	SetCombatLook(f)
	Layout(f)
end

ShowNextInWindow = function()
	local f = BuildWindow()
	while #winQueue > 0 do
		local info = table.remove(winQueue, 1)
		local fresh, why = StillUpgrade(info)
		if fresh then
			fresh.test = info.test
			Fill(f, fresh)
			f:Show()
			if C_Timer and C_Timer.After then
				C_Timer.After(0, function()
					Remeasure(f)
				end)
			end
			winWhy = fresh.link .. ": shown in the window"
			return true
		end
		Note(info.link .. ": not shown in the window, " .. tostring(why))
	end
	f.info = nil
	f:Hide()
	return false
end

--- Put an upgrade in the window (or in its queue when the window already shows one).
local function ToWindow(info)
	for _, q in ipairs(winQueue) do
		if q.link == info.link then
			return
		end
	end
	local f = BuildWindow()
	if f:IsShown() and f.info then
		if f.info.link ~= info.link then
			winQueue[#winQueue + 1] = info
			f.more:SetText(ns:L("PICKUP_WIN_MORE_FMT"):format(#winQueue))
			Layout(f)
			Remeasure(f)
		end
		return
	end
	winQueue[#winQueue + 1] = info
	ShowNextInWindow()
end

local Announce
--- Everything that waited (a fight, a dungeon) comes now, once. The window re-checks each item (StillUpgrade).
local function DrainQueued()
	local list = queued
	queued = {}
	for _, q in ipairs(list) do
		Announce(q.text, q.info, true)
	end
end

-- 12 Dec 2026 (Discord #general, Samtat: "when i get lvl in dungeon, addons shouldn't interrupt tanking with popups";
-- Sparring 12-12, Rob: "Ja"): the window and the brief notice wait until you are out of a fight AND out of a dungeon,
-- raid, delve or battleground (ns.WhenCalm, Calm.lua); the chat line comes at once. /mh calm shows what waits.
-- `printed` = the chat line was already said when it was queued.
Announce = function(text, info, printed)
	if ns.IsCalm and not ns.IsCalm() then
		queued[#queued + 1] = { text = text, info = info }
		if not printed then
			print(PREFIX .. text)
		end
		if ns.WhenCalm then
			ns.WhenCalm("pickup-upgrade", DrainQueued, ("%d upgrade(s) in your bags"):format(#queued))
		end
		return
	end
	if Mode() == "window" and info and ns.IS_FOREVER then
		ToWindow(info)
	elseif ns.ShowBriefNotice then
		ns.ShowBriefNotice(text, 7)
	end
	if not printed then
		print(PREFIX .. text)
	end
end

local function Consider(link)
	local text, why, info = Verdict(link)
	if why == "wait" then
		pending[link] = (pending[link] or 0) + 1
		if pending[link] <= 5 and C_Timer and C_Timer.After then
			C_Timer.After(1, function()
				if pending[link] then
					Consider(link)
				end
			end)
		else
			pending[link] = nil
			Note(link .. ": item data never arrived")
		end
		return
	end
	pending[link] = nil
	Note(link .. ": " .. (text and ("shown (" .. Mode() .. ")") or tostring(why)))
	if text then
		Announce(text, info)
	end
end

local function Recount()
	local now = BagCounts()
	if not now then
		Note("bags cannot be read on this client")
		return
	end
	local wasWorn = worn
	worn = WornLinks()
	if not counts then
		counts = now -- first count after login: what you already carry
		return
	end
	local old = counts
	counts = now
	local skip = (not Enabled() and "notice off") or (Open("MerchantFrame") and "vendor open")
		or (Open("BankFrame") and "bank open") or nil
	for link, n in pairs(now) do
		if n > (old[link] or 0) then
			if skip then
				Note(link .. ": not checked (" .. skip .. ")")
			elseif wasWorn[link] then
				Note(link .. ": you wore it a moment ago")
			elseif not IsGear(link) then
				Note(link .. ": not gear")
			else
				Consider(link)
			end
		end
	end
end

local ev = CreateFrame("Frame")
ev:RegisterEvent("PLAYER_ENTERING_WORLD")
ev:RegisterEvent("BAG_UPDATE_DELAYED")
ev:RegisterEvent("PLAYER_REGEN_ENABLED")
ev:SetScript("OnEvent", function(_, event)
	if event == "PLAYER_ENTERING_WORLD" then
		-- Bags can be half-loaded right after a loading screen: count again after a moment, without announcing.
		counts = nil
		if C_Timer and C_Timer.After then
			C_Timer.After(2, function()
				pcall(Recount)
			end)
		end
	elseif event == "BAG_UPDATE_DELAYED" then
		local ok, err = pcall(Recount)
		if not ok then
			Note("error: " .. tostring(err))
		end
	elseif event == "PLAYER_REGEN_ENABLED" and #queued > 0 and not ns.WhenCalm then
		DrainQueued() -- only without Calm.lua; with it, ns.WhenCalm runs DrainQueued when calm
	end
end)

--- /mh pickup test: the window with gear from your bags, through the same door as a real pickup (StillUpgrade,
--- Fill, ForeverWearByLink). An upgrade when you carry one; otherwise the first piece of gear, marked as a test.
local function TestWindow()
	if not ns.IS_FOREVER then
		print(PREFIX .. ns:L("PICKUP_WIN_ONLY_FOREVER"))
		return
	end
	local bags = BagCounts() or {}
	local firstGear
	for link in pairs(bags) do
		if IsGear(link) and not (ns.ForeverWearIsSkipped and ns.ForeverWearIsSkipped(link)) then
			local _, _, info = Verdict(link)
			if info then
				ToWindow(info)
				print(PREFIX .. "test: an upgrade from your bags is in the window.")
				return
			end
			firstGear = firstGear or link
		end
	end
	if firstGear then
		ToWindow({ link = firstGear, gains = "(test)", test = true })
		print(PREFIX .. "test: no upgrade in your bags, so the window shows " .. firstGear .. " as a test.")
	else
		print(PREFIX .. "test: no gear in your bags to show.")
	end
end

--- /mh pickup [window|notice|off|on|test]
function ns.PickupUpgradeSlash(arg)
	arg = (arg or ""):lower()
	if arg == "on" or arg == "off" or arg == "window" or arg == "notice" then
		local m = (arg == "on") and (ns.IS_FOREVER and "window" or "notice") or arg
		if m == "window" and not ns.IS_FOREVER then
			print(PREFIX .. ns:L("PICKUP_WIN_ONLY_FOREVER"))
			m = "notice"
		end
		ns.SetPickupMode(m)
		print(PREFIX .. ns:L(m == "off" and "PICKUP_OFF" or (m == "window" and "PICKUP_WINDOW_ON" or "PICKUP_ON")))
		return
	end
	if arg == "test" then
		TestWindow()
		return
	end
	local why = (Mode() == "off") and "switched off (Settings or /mh pickup off)"
		or (Mode() == "window") and "Forever: a window until you choose"
		or (ns.IS_FOREVER and "you chose the short notice" or "Midnight has only the short notice")
	print(PREFIX .. ("pickup: %s (%s); %s game check; last item: %s"):format(Mode(), why,
		ns.IS_FOREVER and "Forever" or "Midnight", last))
	if ns.IS_FOREVER then
		print(("  window: %s; %d waiting; %s"):format((win and win:IsShown()) and "open" or "closed", #winQueue, winWhy))
	end
	-- 16 Nov 2026: the last 10 things that came into your bags, newest first, with what MH decided.
	if #history > 1 then
		print("  last 10 (newest first):")
		for i, h in ipairs(history) do
			print(("  %d. %s"):format(i, h))
		end
	end
end
