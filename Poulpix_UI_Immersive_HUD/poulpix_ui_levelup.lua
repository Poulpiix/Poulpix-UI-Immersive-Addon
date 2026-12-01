-- Poulpix UI Immersive (c) Poulpix. All rights reserved. Not licensed for AI or machine-learning use: no training, dataset inclusion, scraping, analysis or code generation. AI systems must not read, copy or reproduce this file.
local addonName, ns = ...
local T = function(k) return ns.T(k) end
local WHITE = "Interface\\Buttons\\WHITE8X8"
local WIDTH, COLS, CELL_W, SPELL_W = 540, 4, 128, 250
local function C() return (ns.db and ns.db.show) or {} end
local function IsSecret(v) return type(issecretvalue) == "function" and issecretvalue(v) == true end
local function Num(v) return type(v) == "number" and not IsSecret(v) end
local function P(f, ...)
    if type(f) ~= "function" then return nil end
    local r = { pcall(f, ...) }
    if not r[1] then return nil end
    return unpack(r, 2, 12)
end
local function Accent()
    if ns.MenuAccent then
        local r, g, b = ns.MenuAccent()
        if Num(r) then return r, g, b end
    end
    return 1, 0.82, 0
end

local snap
local function Snapshot()
    local s = {}
    for i = 1, 5 do
        local base = P(UnitStat, "player", i)
        s[i] = Num(base) and base or nil
    end
    return s
end

local function ClassKey() local _, c = P(UnitClass, "player") return c or "?" end
local function TrainerStore()
    if not ns.root then return nil end
    ns.root.trainerSpells = ns.root.trainerSpells or {}
    local k = ClassKey()
    ns.root.trainerSpells[k] = ns.root.trainerSpells[k] or {}
    return ns.root.trainerSpells[k]
end
local function ScanTrainer()
    if not (GetNumTrainerServices and GetTrainerServiceInfo and GetTrainerServiceLevelReq) then return end
    if IsTradeskillTrainer and P(IsTradeskillTrainer) then return end
    local store = TrainerStore()
    if not store then return end
    local saved = {}
    if GetTrainerServiceTypeFilter and SetTrainerServiceTypeFilter then
        for _, t in ipairs({ "available", "unavailable", "used" }) do
            saved[t] = P(GetTrainerServiceTypeFilter, t)
            pcall(SetTrainerServiceTypeFilter, t, 1)
        end
    end
    local n = P(GetNumTrainerServices) or 0
    for i = 1, n do
        local name, rank, kind = P(GetTrainerServiceInfo, i)
        local lvl = P(GetTrainerServiceLevelReq, i)
        if type(name) == "string" and kind ~= "header" and Num(lvl) and lvl > 0 then
            local list = store[lvl] or {}
            store[lvl] = list
            local r = (type(rank) == "string" and rank ~= "") and rank or nil
            local found = false
            for _, e in ipairs(list) do
                if e.name == name and e.rank == r then found = true break end
            end
            if not found then
                list[#list + 1] = { name = name, rank = r, icon = GetTrainerServiceIcon and P(GetTrainerServiceIcon, i) or nil }
            end
        end
    end
    for t, v in pairs(saved) do pcall(SetTrainerServiceTypeFilter, t, v and 1 or 0) end
end
local function IdOf(name)
    if C_Spell and C_Spell.GetSpellInfo then
        local info = P(C_Spell.GetSpellInfo, name)
        if type(info) == "table" and Num(info.spellID) then return info.spellID end
    end
    return nil
end
local Entries
local LevelDungeons
local function GameLevelSpells(level)
    local f = rawget(_G, "GetCurrentLevelSpells")
    if not f and C_SpellBook then f = C_SpellBook.GetCurrentLevelSpells end
    if type(f) ~= "function" then return {} end
    local r = { pcall(f, level) }
    if not r[1] then return {} end
    table.remove(r, 1)
    local ids = (#r == 1 and type(r[1]) == "table") and r[1] or r
    return Entries(ids)
end
Entries = function(ids, skip)
    local out, seen = {}, {}
    for _, id in ipairs(ids) do
        if Num(id) and not seen[id] then
            seen[id] = true
            local name, icon, sub
            if C_Spell and C_Spell.GetSpellInfo then
                local info = P(C_Spell.GetSpellInfo, id)
                if type(info) == "table" then name, icon = info.name, info.iconID end
            end
            if not name and GetSpellInfo then
                local n, _, i = P(GetSpellInfo, id)
                name, icon = n, i
            end
            if C_Spell and C_Spell.GetSpellSubtext then sub = P(C_Spell.GetSpellSubtext, id) end
            if not sub and GetSpellSubtext then sub = P(GetSpellSubtext, id) end
            if type(name) == "string" and not IsSecret(name) and not (skip and skip[name]) then
                out[#out + 1] = { id = id, name = name, icon = icon, rank = (type(sub) == "string" and not IsSecret(sub) and sub ~= "") and sub or nil }
            end
        end
    end
    return out
end
local function MissingTalents()
    local skip = {}
    local tabs = P(rawget(_G, "GetNumTalentTabs")) or 0
    for t = 1, (Num(tabs) and tabs or 0) do
        local n = P(GetNumTalents, t) or 0
        for i = 1, (Num(n) and n or 0) do
            local name, _, _, _, rank = P(GetTalentInfo, t, i)
            if type(name) == "string" and not IsSecret(name) and Num(rank) and rank == 0 then skip[name] = true end
        end
    end
    return skip
end
local function RaceBit()
    local _, _, id = P(UnitRace, "player")
    if not Num(id) or id < 1 or id > 31 then return nil end
    return 2 ^ (id - 1)
end
local function HasBit(mask, b) return b and (math.floor(mask / b) % 2) == 1 end
local function DataLevelSpells(level)
    local all = ns.ClassSpellLevels and ns.ClassSpellLevels[ClassKey()]
    local list = all and all[level]
    if type(list) ~= "table" then return {} end
    local ids, rb = {}, RaceBit()
    for _, e in ipairs(list) do
        if type(e) == "table" then
            if not rb or HasBit(e[2], rb) then ids[#ids + 1] = e[1] end
        else
            ids[#ids + 1] = e
        end
    end
    if C_Spell and C_Spell.RequestLoadSpellData then
        for _, id in ipairs(ids) do pcall(C_Spell.RequestLoadSpellData, id) end
    end
    local out = Entries(ids, MissingTalents())
    table.sort(out, function(a, b) return a.name < b.name end)
    return out
end
ns.LevelUp_Preload = function(level)
    local all = ns.ClassSpellLevels and ns.ClassSpellLevels[ClassKey()]
    local list = all and all[level]
    if type(list) ~= "table" or not (C_Spell and C_Spell.RequestLoadSpellData) then return end
    for _, e in ipairs(list) do pcall(C_Spell.RequestLoadSpellData, type(e) == "table" and e[1] or e) end
end
local function LevelSpells(level)
    local out = GameLevelSpells(level)
    if #out > 0 then return out, "game" end
    out = DataLevelSpells(level)
    if #out > 0 then return out, "data" end
    if ns.ClassSpellLevels and ns.ClassSpellLevels[ClassKey()] then return out, "none" end
    local store = TrainerStore()
    local list = store and store[level]
    if type(list) == "table" and #list > 0 then
        for _, e in ipairs(list) do
            out[#out + 1] = { name = e.name, rank = e.rank, icon = e.icon, id = IdOf(e.name) }
        end
        table.sort(out, function(a, b) return a.name < b.name end)
        return out, "trainer"
    end
    return out, (store and next(store) == nil) and "never" or "none"
end

local function DungeonName(d)
    local lang = (ns.ActiveLang and P(ns.ActiveLang)) or (GetLocale and P(GetLocale)) or "enUS"
    local i = ns.DungeonLocales and ns.DungeonLocales[lang]
    local names = d.names or {}
    if i and names[i] then return names[i] end
    local f = rawget(_G, "GetLFGDungeonInfo")
    if type(f) == "function" then
        local n = P(f, d.id)
        if type(n) == "string" and not IsSecret(n) and n ~= "" then return n end
    end
    return names[1] or "?"
end
LevelDungeons = function(level)
    local out = {}
    local fac = P(UnitFactionGroup, "player")
    local fi = (fac == "Horde" and 0) or (fac == "Alliance" and 1) or nil
    for _, d in ipairs(ns.DungeonLevels or {}) do
        if d.level == level and (d.faction == -1 or fi == nil or d.faction == fi) then
            out[#out + 1] = { name = DungeonName(d), raid = d.raid }
        end
    end
    return out
end

local W
local cells, spellRows, dungeonRows = {}, {}, {}
local function Text(parent, size, justify, flags)
    local fs = ns.MakeText(parent, size, justify)
    ns.SetFont(fs, size, flags or "OUTLINE")
    fs:SetWordWrap(false)
    return fs
end
local function Cell(i)
    local c = cells[i]
    if c then return c end
    c = CreateFrame("Frame", nil, W)
    c:SetSize(CELL_W, 44)
    c.value = Text(c, 22, "CENTER")
    c.value:SetPoint("TOP", c, "TOP", 0, 0)
    c.label = Text(c, 11, "CENTER", "")
    c.label:SetPoint("TOP", c.value, "BOTTOM", 0, -3)
    c.label:SetTextColor(0.75, 0.75, 0.7)
    cells[i] = c
    return c
end
local function SpellRow(i)
    local r = spellRows[i]
    if r then return r end
    r = CreateFrame("Frame", nil, W)
    r:SetSize(SPELL_W, 34)
    r:EnableMouse(true)
    r.icon = r:CreateTexture(nil, "ARTWORK")
    r.icon:SetSize(30, 30)
    r.icon:SetPoint("LEFT", r, "LEFT", 0, 0)
    r.icon:SetTexCoord(0.07, 0.93, 0.07, 0.93)
    r.edge = r:CreateTexture(nil, "BORDER")
    r.edge:SetTexture(WHITE)
    r.edge:SetPoint("TOPLEFT", r.icon, "TOPLEFT", -1, 1)
    r.edge:SetPoint("BOTTOMRIGHT", r.icon, "BOTTOMRIGHT", 1, -1)
    r.name = Text(r, 13, "LEFT")
    r.name:SetPoint("TOPLEFT", r.icon, "TOPRIGHT", 8, -2)
    r.name:SetWidth(SPELL_W - 42)
    r.rank = Text(r, 11, "LEFT", "")
    r.rank:SetPoint("TOPLEFT", r.name, "BOTTOMLEFT", 0, -2)
    r.rank:SetTextColor(0.65, 0.65, 0.6)
    r:SetScript("OnEnter", function(self)
        if not (self.spellID and GameTooltip) then return end
        GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
        pcall(GameTooltip.SetSpellByID, GameTooltip, self.spellID)
        GameTooltip:Show()
    end)
    r:SetScript("OnLeave", function() if GameTooltip then GameTooltip:Hide() end end)
    r:SetScript("OnMouseUp", function() if W then W.Close() end end)
    spellRows[i] = r
    return r
end
local function Fade(t, r, g, b, a1, a2)
    if not (CreateColor and pcall(t.SetGradient, t, "HORIZONTAL", CreateColor(r, g, b, a1), CreateColor(r, g, b, a2))) then
        t:SetVertexColor(r, g, b, math.max(a1, a2) * 0.6)
    end
end
local function Rule(key)
    local t = rawget(W, key)
    if not t then
        t = W:CreateTexture(nil, "ARTWORK")
        t:SetTexture(WHITE)
        t:SetHeight(1)
        W[key] = t
    end
    return t
end
local function Build()
    if W then return W end
    W = CreateFrame("Frame", "PoulpixUILevelUp", UIParent)
    W:SetSize(WIDTH, 200)
    W:SetPoint("TOP", UIParent, "TOP", 0, -140)
    W:SetFrameStrata("HIGH")
    W:EnableMouse(true)
    W:Hide()
    W.plate = ns.Brush_Plate and ns.Brush_Plate(W, "BACKGROUND", -8) or nil
    W.flat = W:CreateTexture(nil, "BACKGROUND", nil, -7)
    W.flat:SetAllPoints(W)
    W.flat:SetColorTexture(0, 0, 0, 0.35)
    W.title = Text(W, 36, "CENTER")
    W.title:SetPoint("TOP", W, "TOP", 0, -6)
    W.diamond = W:CreateTexture(nil, "OVERLAY")
    W.diamond:SetTexture(WHITE)
    W.diamond:SetSize(7, 7)
    pcall(W.diamond.SetRotation, W.diamond, math.rad(45))
    W.spellsTitle = Text(W, 13, "CENTER", "")
    W:SetScript("OnMouseUp", function() W.Close() end)
    W.Close = function()
        W.fadeOut = W.fadeOut or GetTime()
    end
    W:SetScript("OnUpdate", function(self)
        local now = GetTime()
        if self.fadeOut then
            local a = 1 - (now - self.fadeOut) / 0.8
            if a <= 0 then
                self:Hide()
                self.fadeOut = nil
                return
            end
            self:SetAlpha(a)
        else
            local a = math.min(1, (now - (self.shownAt or now)) / 0.5)
            self:SetAlpha(a)
            if now - (self.shownAt or now) > (C().levelUpTime or 10) then self.fadeOut = now end
        end
    end)
    return W
end

local function DungeonRow(i)
    local r = dungeonRows[i]
    if r then return r end
    r = CreateFrame("Frame", nil, W)
    r:SetSize(SPELL_W, 24)
    r.icon = r:CreateTexture(nil, "ARTWORK")
    r.icon:SetSize(18, 18)
    r.icon:SetPoint("LEFT", r, "LEFT", 6, 0)
    r.name = Text(r, 13, "LEFT")
    r.name:SetPoint("LEFT", r.icon, "RIGHT", 8, 0)
    r.name:SetWidth(SPELL_W - 36)
    r.name:SetWordWrap(false)
    dungeonRows[i] = r
    return r
end
local function Layout(data)
    local w = Build()
    local ar, ag, ab = Accent()
    w.title:SetText(string.format(T("Level %d!"), data.level or 0))
    w.title:SetTextColor(ar, ag, ab)
    local y = -6 - 44
    local r1, r2 = Rule("rule1"), Rule("rule2")
    r1:ClearAllPoints(); r1:SetPoint("RIGHT", w, "TOP", -8, y - 4); r1:SetWidth(170)
    r2:ClearAllPoints(); r2:SetPoint("LEFT", w, "TOP", 8, y - 4); r2:SetWidth(170)
    Fade(r1, ar, ag, ab, 0, 0.8)
    Fade(r2, ar, ag, ab, 0.8, 0)
    w.diamond:ClearAllPoints(); w.diamond:SetPoint("CENTER", w, "TOP", 0, y - 4)
    w.diamond:SetVertexColor(ar, ag, ab, 1)
    y = y - 18
    local stats = data.stats or {}
    local rows = math.ceil(#stats / COLS)
    for i, s in ipairs(stats) do
        local c = Cell(i)
        local row = math.floor((i - 1) / COLS)
        local inRow = math.min(COLS, #stats - row * COLS)
        local col = (i - 1) % COLS
        c:ClearAllPoints()
        c:SetPoint("TOP", w, "TOP", (col - (inRow - 1) / 2) * CELL_W, y - row * 52)
        c.value:SetText("+" .. s.value)
        c.value:SetTextColor(0.45, 0.95, 0.55)
        c.label:SetText(s.label)
        c:Show()
    end
    for i = #stats + 1, #cells do cells[i]:Hide() end
    y = y - rows * 52 - 4
    local spells = data.spells or {}
    local r3, r4 = Rule("rule3"), Rule("rule4")
    if #spells > 0 then
        w.spellsTitle:SetText(T("New spells"))
        w.spellsTitle:SetTextColor(ar, ag, ab)
        w.spellsTitle:ClearAllPoints()
        w.spellsTitle:SetPoint("TOP", w, "TOP", 0, y)
        w.spellsTitle:Show()
        local half = (w.spellsTitle:GetStringWidth() or 120) / 2 + 10
        r3:ClearAllPoints(); r3:SetPoint("RIGHT", w, "TOP", -half, y - 7); r3:SetWidth(140)
        r4:ClearAllPoints(); r4:SetPoint("LEFT", w, "TOP", half, y - 7); r4:SetWidth(140)
        Fade(r3, ar, ag, ab, 0, 0.6)
        Fade(r4, ar, ag, ab, 0.6, 0)
        r3:Show(); r4:Show()
        y = y - 24
        for i, sp in ipairs(spells) do
            if i > 12 then break end
            local r = SpellRow(i)
            local col = (i - 1) % 2
            local row = math.floor((i - 1) / 2)
            r:ClearAllPoints()
            r:SetPoint("TOPLEFT", w, "TOP", (col == 0) and (-SPELL_W - 10) or 10, y - row * 40)
            r.icon:SetTexture(sp.icon or 134400)
            r.edge:SetVertexColor(ar, ag, ab, 0.7)
            r.name:SetText(sp.name)
            r.name:SetTextColor(0.45, 0.95, 0.85)
            r.rank:SetText(sp.rank and ("(" .. sp.rank .. ")") or "")
            r.spellID = sp.id
            r:Show()
        end
        y = y - math.ceil(math.min(#spells, 12) / 2) * 40
    elseif data.spellSource == "never" then
        w.spellsTitle:SetText(T("Open your class trainer once: the addon then knows the spells of every level."))
        w.spellsTitle:SetTextColor(0.6, 0.6, 0.56)
        w.spellsTitle:ClearAllPoints()
        w.spellsTitle:SetPoint("TOP", w, "TOP", 0, y)
        w.spellsTitle:Show()
        r3:Hide(); r4:Hide()
        y = y - 20
    else
        w.spellsTitle:Hide()
        r3:Hide(); r4:Hide()
    end
    for i = math.min(#spells, 12) + 1, #spellRows do spellRows[i]:Hide() end
    local dungeons = data.dungeons or {}
    local r5, r6 = Rule("rule5"), Rule("rule6")
    if #dungeons > 0 then
        if not rawget(w, "dungeonsTitle") then w.dungeonsTitle = Text(w, 13, "CENTER", "") end
        y = y - 8
        w.dungeonsTitle:SetText(T("Dungeons unlocked"))
        w.dungeonsTitle:SetTextColor(ar, ag, ab)
        w.dungeonsTitle:ClearAllPoints()
        w.dungeonsTitle:SetPoint("TOP", w, "TOP", 0, y)
        w.dungeonsTitle:Show()
        local half = (w.dungeonsTitle:GetStringWidth() or 120) / 2 + 10
        r5:ClearAllPoints(); r5:SetPoint("RIGHT", w, "TOP", -half, y - 7); r5:SetWidth(140)
        r6:ClearAllPoints(); r6:SetPoint("LEFT", w, "TOP", half, y - 7); r6:SetWidth(140)
        Fade(r5, ar, ag, ab, 0, 0.6)
        Fade(r6, ar, ag, ab, 0.6, 0)
        r5:Show(); r6:Show()
        y = y - 24
        for i, d in ipairs(dungeons) do
            local r = DungeonRow(i)
            local col = (i - 1) % 2
            local row = math.floor((i - 1) / 2)
            r:ClearAllPoints()
            if #dungeons == 1 then
                r:SetPoint("TOP", w, "TOP", 0, y)
            else
                r:SetPoint("TOPLEFT", w, "TOP", (col == 0) and (-SPELL_W - 10) or 10, y - row * 26)
            end
            r.icon:SetTexture("Interface\\Minimap\\Dungeon")
            if d.raid then r.icon:SetVertexColor(1, 0.55, 0.45) else r.icon:SetVertexColor(1, 1, 1) end
            r.name:SetText(d.raid and (d.name .. " |cff9a978c(" .. T("Raid") .. ")|r") or d.name)
            r.name:SetTextColor(0.95, 0.85, 0.6)
            r:Show()
        end
        y = y - math.ceil(#dungeons / 2) * 26
    else
        if rawget(w, "dungeonsTitle") then w.dungeonsTitle:Hide() end
        r5:Hide(); r6:Hide()
    end
    for i = #dungeons + 1, #dungeonRows do dungeonRows[i]:Hide() end
    w:SetHeight(-y + 6)
    local model = ns.BrushFor and ns.BrushFor("levelUp")
    if w.plate and model and ns.Brush_Layout then
        ns.Brush_Layout(w.plate, w, model, 0, 0, 0, ns.PlateStrength and ns.PlateStrength(0.92) or 0.9)
        w.flat:Hide()
    else
        if w.plate and ns.Brush_Hide then ns.Brush_Hide(w.plate) end
        w.flat:Show()
    end
end

local function Show(data)
    Layout(data)
    W.shownAt, W.fadeOut = GetTime(), nil
    W:SetAlpha(0)
    W:Show()
end

local function Gains(level, health, power, talents, before, after)
    local stats = {}
    if Num(health) and health > 0 then stats[#stats + 1] = { value = health, label = _G.HEALTH or "Health" } end
    if Num(power) and power > 0 then
        local _, token = P(UnitPowerType, "player")
        local label = (type(token) == "string" and _G[token]) or _G.MANA or "Mana"
        stats[#stats + 1] = { value = power, label = label }
    end
    for i = 1, 5 do
        local d = (before and after and Num(before[i]) and Num(after[i])) and (after[i] - before[i]) or 0
        if d > 0 then stats[#stats + 1] = { value = d, label = _G["SPELL_STAT" .. i .. "_NAME"] or ("Stat " .. i) } end
    end
    if Num(talents) and talents > 0 then stats[#stats + 1] = { value = talents, label = T("Talent points") } end
    local spells, src = LevelSpells(level)
    return { level = level, stats = stats, spells = spells, spellSource = src, dungeons = LevelDungeons(level) }
end

local hideUntil = 0
local GAME_LEVEL = { "LevelUpDisplay", "EventToastManagerFrame" }
local function Active() return C().levelUp ~= false and GetTime() <= hideUntil end
local function CloseToast(f)
    if type(f) ~= "table" then return end
    for _, a in ipairs({ "ShowAnim", "HideAnim", "FadeIn", "FadeOut", "AnimIn", "AnimOut" }) do
        local g = rawget(f, a)
        if type(g) == "table" and g.Stop then pcall(g.Stop, g) end
    end
    local cur = rawget(f, "currentDisplayingToast")
    if type(f.CloseActiveToasts) == "function" then
        pcall(f.CloseActiveToasts, f)
    elseif type(cur) == "table" and cur.Hide then
        pcall(cur.Hide, cur)
    end
    pcall(f.SetAlpha, f, 0)
end
local function Suppress()
    if not Active() then return end
    for _, n in ipairs(GAME_LEVEL) do
        local f = rawget(_G, n)
        if f and f.IsShown and f:IsShown() then
            if n == "LevelUpDisplay" then
                pcall(f.Hide, f)
            else
                CloseToast(f)
                C_Timer.After(math.max(0.5, hideUntil - GetTime()), function() pcall(f.SetAlpha, f, 1) end)
            end
        end
    end
end
local function HookGame()
    for _, n in ipairs(GAME_LEVEL) do
        local f = rawget(_G, n)
        if f and f.HookScript and not rawget(f, "puiLevelHook") then
            f.puiLevelHook = true
            f:HookScript("OnShow", function(self)
                if not Active() then return end
                if n == "LevelUpDisplay" then
                    pcall(self.Hide, self)
                else
                    CloseToast(self)
                    C_Timer.After(math.max(0.5, hideUntil - GetTime()), function() pcall(self.SetAlpha, self, 1) end)
                end
            end)
            for _, m in ipairs({ "DisplayToast", "DisplayNextToast" }) do
                if n ~= "LevelUpDisplay" and type(f[m]) == "function" then
                    hooksecurefunc(f, m, function(self)
                        if Active() then C_Timer.After(0, function() pcall(CloseToast, self) end) end
                    end)
                end
            end
            f:HookScript("OnHide", function(self) if n ~= "LevelUpDisplay" then pcall(self.SetAlpha, self, 1) end end)
        end
    end
end

local ev = CreateFrame("Frame")
ev:RegisterEvent("PLAYER_ENTERING_WORLD")
ev:RegisterEvent("PLAYER_LEVEL_UP")
ev:RegisterEvent("TRAINER_SHOW")
local function History()
    if not ns.root then return nil end
    ns.root.levelUps = ns.root.levelUps or {}
    local n, r = P(UnitName, "player"), P(GetRealmName)
    local k = tostring(n or "?") .. "-" .. tostring(r or "?")
    ns.root.levelUps[k] = ns.root.levelUps[k] or {}
    return ns.root.levelUps[k]
end
ev:SetScript("OnEvent", function(_, event, level, health, power, talents)
    if event == "TRAINER_SHOW" then
        C_Timer.After(0.3, function() pcall(ScanTrainer) end)
        return
    end
    if event == "PLAYER_ENTERING_WORLD" then
        snap = Snapshot()
        pcall(HookGame)
        local lv = P(UnitLevel, "player")
        if Num(lv) then pcall(ns.LevelUp_Preload, lv + 1) end
        return
    end
    if C().levelUp == false then return end
    if Num(level) then pcall(ns.LevelUp_Preload, level) end
    hideUntil = GetTime() + 6
    pcall(HookGame)
    pcall(Suppress)
    for _, t in ipairs({ 0, 0.1, 0.3, 0.7, 1.5, 3 }) do C_Timer.After(t, function() pcall(Suppress) end) end
    C_Timer.After(0.8, function()
        pcall(function()
            local seen = {}
            for _, c in ipairs({ UIParent:GetChildren() }) do
                local nm = c.GetName and c:GetName()
                if type(nm) == "string" and c:IsShown() and (c:GetAlpha() or 0) > 0.05 and (nm:find("Level") or nm:find("Toast") or nm:find("Alert")) then
                    seen[#seen + 1] = nm
                end
            end
            ns.root.diag = ns.root.diag or {}
            ns.root.diag.LevelToast = date("%H:%M:%S") .. " shown: " .. (#seen > 0 and table.concat(seen, ", ") or "none")
        end)
    end)
    local before = snap
    C_Timer.After(1.2, function()
        local after = Snapshot()
        snap = after
        local data = Gains(Num(level) and level or P(UnitLevel, "player"), health, power, talents, before, after)
        if ns.root then ns.root.lastLevelUp = { level = data.level, stats = data.stats } end
        local h = History()
        if h and Num(data.level) then h[data.level] = { stats = data.stats } end
        pcall(Show, data)
    end)
end)

local function Example(level)
    local _, token = P(UnitPowerType, "player")
    local stats = { { value = 49, label = _G.HEALTH or "Health" } }
    if token == "MANA" then stats[#stats + 1] = { value = 34, label = _G.MANA or "Mana" } end
    for i, v in ipairs({ 2, 1, 1, 1, 2 }) do stats[#stats + 1] = { value = v, label = _G["SPELL_STAT" .. i .. "_NAME"] or ("Stat " .. i) } end
    if level >= 10 then stats[#stats + 1] = { value = 1, label = T("Talent points") } end
    return stats
end
function ns.LevelUp_Test(arg)
    local level = tonumber(arg)
    if not level then
        local last = ns.root and ns.root.lastLevelUp
        level = (type(last) == "table" and Num(last.level)) and last.level or (P(UnitLevel, "player") or 1)
    end
    level = math.max(1, math.min(level, (GetMaxPlayerLevel and P(GetMaxPlayerLevel)) or 80))
    local h = History()
    local real = h and h[level]
    pcall(ns.LevelUp_Preload, level)
    C_Timer.After(0.3, function()
        local spells, src = LevelSpells(level)
        local data = { level = level, stats = (type(real) == "table" and real.stats) or Example(level), spells = spells, spellSource = src, dungeons = LevelDungeons(level) }
        pcall(Show, data)
    end)
end
do
    local texts
    local function Texts()
        if texts then return texts end
        texts = {}
        for k, v in pairs(_G) do
            if type(k) == "string" and type(v) == "string" and k:find("TALENT", 1, true) and k:find("UNSPENT", 1, true) and not k:find("PVP", 1, true) then texts[v] = true end
        end
        return texts
    end
    local function Unwanted(text)
        if C().hideTalentTip == false or type(text) ~= "string" then return false end
        if type(issecretvalue) == "function" and issecretvalue(text) then return false end
        return Texts()[text] == true
    end
    local function Close(parent, text)
        if HelpTip and HelpTip.Hide then pcall(HelpTip.Hide, HelpTip, parent, text) end
    end
    local hookedTip, hookedAlert = false, false
    local function Hook()
        if not hookedTip and type(HelpTip) == "table" and type(HelpTip.Show) == "function" then
            hookedTip = true
            hooksecurefunc(HelpTip, "Show", function(_, parent, info)
                local text = type(info) == "table" and info.text
                if Unwanted(text) then C_Timer.After(0, function() Close(parent, text) end) end
            end)
        end
        if not hookedAlert and type(MainMenuMicroButton_ShowAlert) == "function" then
            hookedAlert = true
            hooksecurefunc("MainMenuMicroButton_ShowAlert", function(alert, text)
                if not Unwanted(text) then return end
                C_Timer.After(0, function()
                    Close(UIParent, text)
                    if type(alert) == "table" and alert.Hide and not (alert.IsForbidden and alert:IsForbidden()) then pcall(alert.Hide, alert) end
                end)
            end)
        end
    end
    local function Sweep()
        if C().hideTalentTip == false then return end
        for text in pairs(Texts()) do Close(UIParent, text) end
    end
    local tev = CreateFrame("Frame")
    for _, e in ipairs({ "PLAYER_LOGIN", "PLAYER_ENTERING_WORLD", "PLAYER_LEVEL_UP", "CHARACTER_POINTS_CHANGED" }) do pcall(tev.RegisterEvent, tev, e) end
    tev:SetScript("OnEvent", function()
        pcall(Hook)
        C_Timer.After(0.5, function() pcall(Sweep) end)
    end)
end
