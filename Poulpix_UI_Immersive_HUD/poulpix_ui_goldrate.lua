-- Poulpix UI Immersive (c) Poulpix. All rights reserved.
-- Gold counter: what this character earns while playing, per second, minute, hour and day.
-- Money picked up (loot, quests) apart from the items looted, the items valued at the vendor and at
-- the auction house (Auctionator's last scan). Kept per character across /reload and logout until reset.
-- Shown in the tooltip of the gold (bag window, data bar), under the gold of your characters.
-- Fed by poulpix_ui_auto.lua (ns.Gold_Money, ns.Gold_Item), which already parses the loot messages and
-- leaves out the money of vendors, trade, mail, bank and the auction house.
local addonName, ns = ...
local T = function(k) return ns.T(k) end
local WHITE = "Interface\\Buttons\\WHITE8X8"
local CALLER = "Poulpix UI Immersive"
local function C() return (ns.db and ns.db.auto) or {} end
local function IsSecret(v) return type(issecretvalue) == "function" and issecretvalue(v) == true end
local function Num(v) return type(v) == "number" and not IsSecret(v) end
local function P(f, ...)
    if type(f) ~= "function" then return nil end
    local r = { pcall(f, ...) }
    if not r[1] then return nil end
    return unpack(r, 2, 12)
end

-- data: ns.root.goldTrack["Name-Realm"] = { elapsed = seconds played before this login, money = copper,
-- items = { [itemID] = { n = count, l = link } } }
local loginAt = GetTime()
local function Key()
    local n, r = P(UnitName, "player"), P(GetRealmName)
    return tostring(n or "?") .. "-" .. tostring(r or "?")
end
local function Data()
    if not ns.root then return nil end
    ns.root.goldTrack = ns.root.goldTrack or {}
    local k = Key()
    local d = ns.root.goldTrack[k]
    if type(d) ~= "table" then
        d = { elapsed = 0, money = 0, items = {} }
        ns.root.goldTrack[k] = d
    end
    d.items = d.items or {}
    return d
end
local function Elapsed(d) return (d.elapsed or 0) + math.max(0, GetTime() - loginAt) end

-- prices: vendor from the item info, auction house from Auctionator (nil when it has no price)
local function VendorPrice(id)
    local price
    if C_Item and C_Item.GetItemInfo then price = select(11, P(C_Item.GetItemInfo, id))
    elseif GetItemInfo then price = select(11, P(GetItemInfo, id)) end
    return Num(price) and price or 0
end
local function HasAuctionator()
    local a = rawget(_G, "Auctionator")
    return type(a) == "table" and type(a.API) == "table" and type(a.API.v1) == "table"
end
local function AuctionPrice(id, link)
    if not HasAuctionator() then return nil end
    local api = Auctionator.API.v1
    local v
    if type(link) == "string" and api.GetAuctionPriceByItemLink then v = P(api.GetAuctionPriceByItemLink, CALLER, link) end
    if not Num(v) and api.GetAuctionPriceByItemID then v = P(api.GetAuctionPriceByItemID, CALLER, id) end
    return Num(v) and v or nil
end

-- totals, worked out again every few seconds (prices change after a scan, item info arrives late)
local totals = { vendor = 0, ah = 0, ahMix = 0, list = {}, at = -100 }
local function Compute(d)
    local list, vendor, ah, mix = {}, 0, 0, 0
    for id, e in pairs(d.items) do
        local n = e.n or 0
        local v = VendorPrice(id) * n
        local a = AuctionPrice(id, e.l)
        a = a and a * n or nil
        vendor = vendor + v
        if a then ah = ah + a end
        mix = mix + (a or v)
        list[#list + 1] = { id = id, link = e.l, n = n, vendor = v, ah = a }
    end
    table.sort(list, function(x, y)
        local vx, vy = x.ah or x.vendor, y.ah or y.vendor
        if vx ~= vy then return vx > vy end
        return x.id < y.id
    end)
    totals.vendor, totals.ah, totals.ahMix, totals.list, totals.at = vendor, ah, mix, list, GetTime()
end

-- money in short: 12g 05s, 3s 40c, 7c, 0.4c
local function Money(c)
    if not Num(c) then return "-" end
    if c < 10 and c ~= math.floor(c) then return string.format("%.1f|cffeda55fc|r", c) end
    c = math.floor(c + 0.5)
    local g, s, cu = math.floor(c / 10000), math.floor(c / 100) % 100, c % 100
    if g > 0 then return string.format("%d|cffffd700g|r %02d|cffc7c7cfs|r", g, s) end
    if s > 0 then return string.format("%d|cffc7c7cfs|r %02d|cffeda55fc|r", s, cu) end
    return string.format("%d|cffeda55fc|r", cu)
end
local function Clock(s)
    s = math.floor(s)
    return string.format("%d:%02d:%02d", math.floor(s / 3600), math.floor(s / 60) % 60, s % 60)
end

-- tooltip: gold of the characters, the counter, the looted items (same look as ns.ShowTip)
local PAD, ROW_H, HEAD_H = 10, 15, 17
local tipF
local cells, itemRows, charRows = {}, {}, {}
local PERIODS = { 1, 60, 3600, 86400 }
local function Text(size, justify, r, g, b)
    local fs = ns.MakeText(tipF, size, justify)
    ns.SetFont(fs, size, "OUTLINE")
    fs:SetTextColor(r or 0.85, g or 0.85, b or 0.8)
    fs:SetWordWrap(false)
    return fs
end
local LABEL_W, COL_W = 104, 62
local WIDTH = LABEL_W + 5 * COL_W
local function Row(i)
    local row = cells[i]
    if row then return row end
    row = { label = Text(11, "LEFT") }
    for c = 1, 5 do row[c] = Text(11, "RIGHT") end
    cells[i] = row
    return row
end
local function PlaceRow(row, y)
    row.label:ClearAllPoints()
    row.label:SetPoint("TOPLEFT", tipF, "TOPLEFT", PAD, y)
    row.label:SetWidth(LABEL_W - 4)
    for c = 1, 5 do
        row[c]:ClearAllPoints()
        row[c]:SetPoint("TOPRIGHT", tipF, "TOPLEFT", PAD + LABEL_W + c * COL_W, y)
        row[c]:SetWidth(COL_W - 2)
        row[c]:Show()
    end
    row.label:Show()
end
local function ItemRow(i)
    local r = itemRows[i]
    if r then return r end
    r = { icon = tipF:CreateTexture(nil, "ARTWORK"), name = Text(11, "LEFT"), vendor = Text(11, "RIGHT"), ah = Text(11, "RIGHT") }
    r.icon:SetSize(13, 13)
    r.icon:SetTexCoord(0.07, 0.93, 0.07, 0.93)
    itemRows[i] = r
    return r
end
local function CharRow(i)
    local r = charRows[i]
    if r then return r end
    r = { name = Text(11, "LEFT"), money = Text(11, "RIGHT", 1, 1, 1) }
    charRows[i] = r
    return r
end
local function Line(key)
    tipF[key] = rawget(tipF, key) or tipF:CreateTexture(nil, "BORDER")
    local t = tipF[key]
    t:SetTexture(WHITE)
    t:SetHeight(1)
    t:SetVertexColor(1, 1, 1, 0.12)
    return t
end
local function Build()
    if tipF then return tipF end
    tipF = CreateFrame("Frame", "PoulpixUIGoldTip", UIParent)
    tipF:SetFrameStrata("TOOLTIP")
    tipF:SetClampedToScreen(true)
    tipF:EnableMouse(false)
    tipF.bg = tipF:CreateTexture(nil, "BACKGROUND")
    tipF.bg:SetTexture(WHITE)
    tipF.bg:SetAllPoints(tipF)
    tipF.bg:SetVertexColor(0.03, 0.03, 0.03, 0.9)
    tipF.top = tipF:CreateTexture(nil, "BORDER")
    tipF.bottom = tipF:CreateTexture(nil, "BORDER")
    for _, l in ipairs({ tipF.top, tipF.bottom }) do l:SetTexture(WHITE); l:SetHeight(1) end
    tipF.top:SetPoint("TOPLEFT"); tipF.top:SetPoint("TOPRIGHT")
    tipF.bottom:SetPoint("BOTTOMLEFT"); tipF.bottom:SetPoint("BOTTOMRIGHT")
    tipF.charsTitle = Text(12, "LEFT", 0.95, 0.85, 0.55)
    tipF.title = Text(12, "LEFT", 0.95, 0.85, 0.55)
    tipF.clock = Text(11, "RIGHT", 0.7, 0.7, 0.66)
    tipF.itemsTitle = Text(11, "LEFT", 0.95, 0.85, 0.55)
    tipF.itemsVendor = Text(11, "RIGHT", 0.6, 0.6, 0.56)
    tipF.itemsAh = Text(11, "RIGHT", 0.6, 0.6, 0.56)
    tipF.more = Text(11, "LEFT", 0.6, 0.6, 0.56)
    tipF.hint = Text(10, "LEFT", 0.6, 0.6, 0.56)
    tipF:Hide()
    return tipF
end
local function Characters()
    local D = ns.BagsData
    if not (D and D.Characters) then return {} end
    local ok, list = pcall(D.Characters)
    return ok and type(list) == "table" and list or {}
end

local SAMPLE = {
    elapsed = 5400, money = 128450,
    list = { { icon = 134939, link = "|cffffffff[Linen Cloth]|r", n = 34, vendor = 340, ah = 3400 },
        { icon = 133971, link = "|cff1eff00[Shadowgem]|r", n = 2, vendor = 300, ah = 8200 },
        { icon = 134257, link = "|cff9d9d9d[Torn Bear Pelt]|r", n = 5, vendor = 275 } },
}
local function Layout()
    local f = Build()
    local c = C()
    local d = Data()
    if not d then return end
    local ar, ag, ab = 0.95, 0.85, 0.55
    if ns.MenuAccent then
        local r1, g1, b1 = ns.MenuAccent()
        if type(r1) == "number" then ar, ag, ab = r1, g1, b1 end
    end
    f.top:SetVertexColor(ar, ag, ab, 0.55)
    f.bottom:SetVertexColor(ar, ag, ab, 0.55)
    for _, fs in ipairs({ f.charsTitle, f.title, f.itemsTitle }) do fs:SetTextColor(ar, ag, ab) end
    local y = -PAD
    -- 1. gold of the characters
    local chars = Characters()
    local nc = 0
    if #chars > 0 then
        f.charsTitle:ClearAllPoints()
        f.charsTitle:SetPoint("TOPLEFT", f, "TOPLEFT", PAD, y)
        f.charsTitle:SetText(T("Gold of your characters"))
        f.charsTitle:Show()
        y = y - HEAD_H
        local total = 0
        for i, ch in ipairs(chars) do
            local m = ch.data and ch.data.money or 0
            total = total + m
            if i <= 10 then
                local r = CharRow(i)
                r.name:ClearAllPoints(); r.name:SetPoint("TOPLEFT", f, "TOPLEFT", PAD, y); r.name:SetWidth(WIDTH - COL_W * 2)
                r.money:ClearAllPoints(); r.money:SetPoint("TOPRIGHT", f, "TOPLEFT", PAD + WIDTH, y); r.money:SetWidth(COL_W * 2)
                r.name:SetText((ch.data and ch.data.name) or ch.key or "?")
                local cr, cg, cb = 1, 1, 1
                if ns.BagsData.ClassColor then cr, cg, cb = ns.BagsData.ClassColor(ch.data and ch.data.class) end
                r.name:SetTextColor(cr or 1, cg or 1, cb or 1)
                r.money:SetText(Money(m))
                r.name:Show(); r.money:Show()
                nc = i
                y = y - ROW_H
            end
        end
        if #chars > 1 then
            nc = nc + 1
            local r = CharRow(nc)
            r.name:ClearAllPoints(); r.name:SetPoint("TOPLEFT", f, "TOPLEFT", PAD, y); r.name:SetWidth(WIDTH - COL_W * 2)
            r.money:ClearAllPoints(); r.money:SetPoint("TOPRIGHT", f, "TOPLEFT", PAD + WIDTH, y); r.money:SetWidth(COL_W * 2)
            r.name:SetText(T("Total")); r.name:SetTextColor(1, 0.82, 0)
            r.money:SetText(Money(total))
            r.name:Show(); r.money:Show()
            y = y - ROW_H
        end
        y = y - 6
    else
        f.charsTitle:Hide()
    end
    for i = nc + 1, #charRows do charRows[i].name:Hide(); charRows[i].money:Hide() end
    if c.goldRate == false then
        for _, row in ipairs(cells) do row.label:Hide(); for k = 1, 5 do row[k]:Hide() end end
        for _, r in ipairs(itemRows) do r.icon:Hide(); r.name:Hide(); r.vendor:Hide(); r.ah:Hide() end
        for _, k in ipairs({ "title", "clock", "itemsTitle", "itemsVendor", "itemsAh", "more", "hint" }) do f[k]:Hide() end
        if rawget(f, "sep1") then f.sep1:Hide() end
        if rawget(f, "sep2") then f.sep2:Hide() end
        f:SetSize(WIDTH + PAD * 2, -y + PAD - 6)
        return
    end
    -- 2. the counter
    local preview = (d.money or 0) == 0 and next(d.items) == nil and ns.Preview and ns.Preview()
    local el, money, vendor, ah, list
    if preview then
        el, money, list = SAMPLE.elapsed, SAMPLE.money, SAMPLE.list
        vendor, ah = 0, 0
        for _, e in ipairs(list) do vendor = vendor + e.vendor; ah = ah + (e.ah or e.vendor) end
    else
        if GetTime() - totals.at > 5 then Compute(d) end
        el, money, vendor, ah, list = Elapsed(d), d.money or 0, totals.vendor, totals.ahMix, totals.list
    end
    local s1 = Line("sep1")
    s1:ClearAllPoints()
    s1:SetPoint("TOPLEFT", f, "TOPLEFT", PAD, y + 3)
    s1:SetPoint("TOPRIGHT", f, "TOPLEFT", PAD + WIDTH, y + 3)
    s1:SetShown(#chars > 0)
    f.title:ClearAllPoints()
    f.title:SetPoint("TOPLEFT", f, "TOPLEFT", PAD, y)
    f.title:SetText(T("Gold counter"))
    f.title:Show()
    f.clock:ClearAllPoints()
    f.clock:SetPoint("TOPRIGHT", f, "TOPLEFT", PAD + WIDTH, y)
    f.clock:SetWidth(COL_W * 2)
    f.clock:SetText(Clock(el))
    f.clock:Show()
    y = y - HEAD_H
    local rate = math.max(el, 60)
    local auc = HasAuctionator()
    local rows = {
        { "", T("Total"), T("/s"), T("/min"), T("/h"), T("/day"), head = true },
        { T("Gold"), money },
        { T("Items (vendor)"), vendor },
        { T("Items (AH)"), ah, noAh = not auc },
        { T("Total (vendor)"), money + vendor, total = true },
        { T("Total (AH)"), money + ah, total = true, noAh = not auc },
    }
    for i, def in ipairs(rows) do
        local row = Row(i)
        PlaceRow(row, y)
        row.label:SetText(def[1])
        if def.head then
            for k = 1, 5 do row[k]:SetText(def[k + 1]); row[k]:SetTextColor(0.6, 0.6, 0.56) end
        elseif def.noAh then
            row[1]:SetText("|cff888888" .. T("no Auctionator") .. "|r")
            row[1]:SetWidth(COL_W * 3)
            for k = 2, 5 do row[k]:SetText("") end
        else
            local v = def[2] or 0
            row[1]:SetText(Money(v))
            for k = 1, 4 do row[k + 1]:SetText(Money(v / rate * PERIODS[k])) end
            local cr, cg, cb = 0.85, 0.85, 0.8
            if def.total then cr, cg, cb = 1, 0.85, 0.4 end
            for k = 1, 5 do row[k]:SetTextColor(cr, cg, cb) end
        end
        if def.total then row.label:SetTextColor(1, 0.85, 0.4) else row.label:SetTextColor(0.78, 0.78, 0.74) end
        y = y - ROW_H
    end
    -- 3. looted items, the most valuable first
    y = y - 6
    local s2 = Line("sep2")
    s2:ClearAllPoints()
    s2:SetPoint("TOPLEFT", f, "TOPLEFT", PAD, y + 3)
    s2:SetPoint("TOPRIGHT", f, "TOPLEFT", PAD + WIDTH, y + 3)
    s2:Show()
    f.itemsTitle:ClearAllPoints()
    f.itemsTitle:SetPoint("TOPLEFT", f, "TOPLEFT", PAD, y)
    f.itemsTitle:SetText(string.format(T("Looted items (%d)"), #list))
    f.itemsTitle:Show()
    f.itemsVendor:ClearAllPoints()
    f.itemsVendor:SetPoint("TOPRIGHT", f, "TOPLEFT", PAD + LABEL_W + 4 * COL_W, y)
    f.itemsVendor:SetWidth(COL_W - 2)
    f.itemsVendor:SetText(T("Vendor"))
    f.itemsVendor:SetShown(#list > 0)
    f.itemsAh:ClearAllPoints()
    f.itemsAh:SetPoint("TOPRIGHT", f, "TOPLEFT", PAD + WIDTH, y)
    f.itemsAh:SetWidth(COL_W - 2)
    f.itemsAh:SetText(T("AH"))
    f.itemsAh:SetShown(#list > 0 and auc)
    y = y - HEAD_H
    local maxRows = c.goldRows or 8
    local shown = 0
    for i = 1, math.min(#list, maxRows) do
        local e = list[i]
        local r = ItemRow(i)
        local icon = e.icon
        if not icon and C_Item and C_Item.GetItemIconByID then icon = P(C_Item.GetItemIconByID, e.id) end
        r.icon:SetTexture(icon or 134400)
        r.icon:ClearAllPoints()
        r.icon:SetPoint("TOPLEFT", f, "TOPLEFT", PAD, y)
        r.name:ClearAllPoints()
        r.name:SetPoint("TOPLEFT", f, "TOPLEFT", PAD + 17, y)
        r.name:SetWidth(LABEL_W + 3 * COL_W - 21)
        r.name:SetText((e.link or ("item:" .. tostring(e.id))) .. (e.n > 1 and ("  x" .. e.n) or ""))
        r.vendor:ClearAllPoints()
        r.vendor:SetPoint("TOPRIGHT", f, "TOPLEFT", PAD + LABEL_W + 4 * COL_W, y)
        r.vendor:SetWidth(COL_W - 2)
        r.vendor:SetText(e.vendor > 0 and Money(e.vendor) or "|cff888888-|r")
        r.ah:ClearAllPoints()
        r.ah:SetPoint("TOPRIGHT", f, "TOPLEFT", PAD + WIDTH, y)
        r.ah:SetWidth(COL_W - 2)
        r.ah:SetText(e.ah and Money(e.ah) or "|cff888888-|r")
        r.icon:Show(); r.name:Show(); r.vendor:Show(); r.ah:SetShown(auc)
        shown = i
        y = y - ROW_H
    end
    for i = shown + 1, #itemRows do
        local r = itemRows[i]
        r.icon:Hide(); r.name:Hide(); r.vendor:Hide(); r.ah:Hide()
    end
    if #list > shown then
        f.more:ClearAllPoints()
        f.more:SetPoint("TOPLEFT", f, "TOPLEFT", PAD + 17, y)
        f.more:SetText(string.format(T("and %d more"), #list - shown))
        f.more:Show()
        y = y - ROW_H
    else
        f.more:Hide()
    end
    if #list == 0 then
        f.more:ClearAllPoints()
        f.more:SetPoint("TOPLEFT", f, "TOPLEFT", PAD, y)
        f.more:SetText(T("Nothing looted yet"))
        f.more:Show()
        y = y - ROW_H
    end
    -- how to start again
    y = y - 4
    f.hint:ClearAllPoints()
    f.hint:SetPoint("TOPLEFT", f, "TOPLEFT", PAD, y)
    f.hint:SetText(T("Shift + right click: reset the gold counter"))
    f.hint:Show()
    y = y - 13
    f:SetSize(WIDTH + PAD * 2, -y + PAD - 2)
end

local tipOwner
local function Place(f, owner)
    f:ClearAllPoints()
    if ns.db and ns.db.show and ns.db.show.cursorTooltips ~= false then
        local x, y = GetCursorPosition()
        local s = UIParent:GetEffectiveScale()
        x, y = x / s, y / s
        -- above the cursor, or below when there is no room
        if y + 14 + f:GetHeight() > UIParent:GetHeight() then
            f:SetPoint("TOPLEFT", UIParent, "BOTTOMLEFT", x + 18, y - 14)
        else
            f:SetPoint("BOTTOMLEFT", UIParent, "BOTTOMLEFT", x + 18, y + 14)
        end
    else
        local _, oy = owner:GetCenter()
        if oy and oy > UIParent:GetHeight() / 2 then f:SetPoint("TOP", owner, "BOTTOM", 0, -8)
        else f:SetPoint("BOTTOM", owner, "TOP", 0, 8) end
    end
end
-- shown by the gold of the bag window and of the data bar
function ns.Gold_ShowTip(owner)
    if not (ns.db and owner) then return end
    local f = Build()
    tipOwner = owner
    if GameTooltip then GameTooltip:Hide() end
    if ns.HideTip then ns.HideTip() end
    pcall(Layout)
    Place(f, owner)
    f:Show()
    local acc = 0
    f:SetScript("OnUpdate", function(self, dt)
        if not (tipOwner and tipOwner:IsVisible() and tipOwner:IsMouseOver()) then
            self:Hide()
            self:SetScript("OnUpdate", nil)
            tipOwner = nil
            return
        end
        acc = acc + dt
        if acc >= 1 then acc = 0; pcall(Layout) end
        Place(self, tipOwner)
    end)
end
function ns.Gold_HideTip()
    if tipF then tipF:Hide(); tipF:SetScript("OnUpdate", nil) end
    tipOwner = nil
end
-- Shift + right click on the gold
function ns.Gold_Click(button)
    if button == "RightButton" and IsShiftKeyDown and IsShiftKeyDown() then
        ns.Gold_Reset()
        return true
    end
    return false
end

function ns.Gold_Money(copper)
    if not Num(copper) or copper <= 0 then return end
    local d = Data()
    if not d then return end
    d.money = (d.money or 0) + copper
end
-- created items (crafting) are not earnings: only looted and received ones come here
function ns.Gold_Item(id, link, count)
    if not Num(id) then return end
    local d = Data()
    if not d then return end
    local e = d.items[id]
    if not e then
        e = { n = 0 }
        d.items[id] = e
    end
    e.n = e.n + (Num(count) and count or 1)
    if type(link) == "string" and not IsSecret(link) then e.l = link end
    totals.at = -100
end
function ns.Gold_Reset()
    local d = Data()
    if not d then return end
    d.elapsed, d.money, d.items = 0, 0, {}
    loginAt = GetTime()
    totals.at = -100
    if tipF and tipF:IsShown() then pcall(Layout) end
    if ns.Print then ns.Print(T("Gold counter reset.")) end
end
function ns.Gold_Apply()
    if tipF and tipF:IsShown() then pcall(Layout) end
end

function ns.Gold_Init()
    if ns.goldInit then return end
    ns.goldInit = true
    loginAt = GetTime()
    local ev = CreateFrame("Frame")
    ev:RegisterEvent("PLAYER_LOGOUT")
    ev:SetScript("OnEvent", function()
        local d = Data()
        if d then d.elapsed = Elapsed(d); loginAt = GetTime() end
    end)
end
