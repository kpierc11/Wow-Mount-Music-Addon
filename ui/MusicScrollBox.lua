local _, ns = ...

-- 2. Music ScrollBox Setup
local musicScrollBoxContainer = CreateFrame("Frame", nil, ns.mountMusicSettingsContainer, "BackdropTemplate")
musicScrollBoxContainer:SetSize(350, 520)
musicScrollBoxContainer.layoutIndex = 2

musicScrollBoxContainer:SetBackdrop({
    bgFile = "Interface\\Buttons\\WHITE8X8",
    edgeFile = "Interface\\Buttons\\WHITE8X8",
    edgeSize = 1,
})


-- Dark translucent fill + subtle thin grey border
musicScrollBoxContainer:SetBackdropColor(0.05, 0.06, 0.08, 0.8)
musicScrollBoxContainer:SetBackdropBorderColor(0.25, 0.27, 0.3, 0.9)

local musicScrollBoxInnerContainer = CreateFrame("Frame", nil, musicScrollBoxContainer, "VerticalLayoutFrame")
musicScrollBoxInnerContainer:SetAllPoints()
musicScrollBoxInnerContainer.spacing = 10
musicScrollBoxInnerContainer.leftPadding = 20
musicScrollBoxInnerContainer.rightPadding = 12
musicScrollBoxInnerContainer.topPadding = 10
musicScrollBoxInnerContainer.bottomPadding = 12


local boxTitle = CreateFrame("Frame", nil, musicScrollBoxInnerContainer)
boxTitle:SetSize(300, 24)
boxTitle:SetPoint("TOPLEFT", musicScrollBoxInnerContainer, "TOP", 0, -10)
boxTitle.layoutIndex = 1

local title = boxTitle:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
title:SetPoint("LEFT")
title:SetText("Song Selection")

ns.musicScrollBox = CreateFrame("Frame", nil, musicScrollBoxInnerContainer, "WowScrollBoxList")
ns.musicScrollBox.layoutIndex = 2
ns.musicScrollBox.align = "TOP"
ns.musicScrollBox.topPadding = 20
ns.musicScrollBox:SetSize(270, 440)

local musicScrollBar = CreateFrame("EventFrame", nil, musicScrollBoxInnerContainer, "MinimalScrollBar")
musicScrollBar:SetPoint("TOPLEFT", ns.musicScrollBox, "TOPRIGHT", 6, 0)
musicScrollBar:SetPoint("BOTTOMLEFT", ns.musicScrollBox, "BOTTOMRIGHT", 6, 0)

local musicScrollView = CreateScrollBoxListTreeListView()
musicScrollView:SetPadding(8, 8, 6, 6, 4)

local topLevelHeight = 22
local topLevelGap    = 6
local nestedHeight   = 22
local depth3Height   = 30
local depth2Height   = 30

musicScrollView:SetElementExtentCalculator(function(dataIndex, node)
    local depth = node:GetDepth()

    if depth == 1 then
        return (dataIndex > 1) and (topLevelHeight + topLevelGap) or topLevelHeight
    elseif depth == 2 then
        return depth2Height
    elseif depth == 3 then
        return depth3Height
    end

    return nestedHeight
end)

musicScrollView:SetElementIndent(12)

ScrollUtil.InitScrollBoxListWithScrollBar(ns.musicScrollBox, musicScrollBar, musicScrollView)

local function musicInitializer(button, node)
    local depth = node:GetDepth()
    local data = node:GetData()

    button.node = node
    if not button.initialized then
        button.initialized = true

        -- Expandable header button (used for Expansions & Categories)
        button.header = CreateFrame("Button", nil, button, "QuestLogHeaderTemplate")
        button.header:SetHeight(22)
        button.header:SetScript("OnClick", function()
            button.node:ToggleCollapsed()
        end)

        -- Modern clickable track row container
        button.trackRow = CreateFrame("Button", nil, button)
        button.trackRow:SetAllPoints(button)
        button.trackRow:SetHighlightTexture("Interface\\QuestFrame\\UI-QuestTitleHighlight", "ADD")

        -- Modern flat checkbox template (replaces classic UICheckButtonTemplate)
        button.checkbox = CreateFrame("CheckButton", nil, button.trackRow, "MinimalCheckboxTemplate")
        button.checkbox:SetSize(20, 20)
        button.checkbox:SetPoint("LEFT", button.trackRow, "LEFT", 2, 0)

        button.checkbox.label = button.trackRow:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        button.checkbox.label:SetPoint("LEFT", button.checkbox, "RIGHT", 6, 0)
        button.checkbox.label:SetPoint("RIGHT", button.trackRow, "RIGHT", -4, 0)
        button.checkbox.label:SetJustifyH("LEFT")

        local function toggleTrack()
            local currentData = button.node:GetData()
            currentData.isChecked = not currentData.isChecked
            button.checkbox:SetChecked(currentData.isChecked)
            button.checkbox.label:SetFontObject(currentData.isChecked and "GameFontNormalSmall" or "GameFontHighlightSmall")
        end

        button.checkbox:SetScript("OnClick", toggleTrack)
        button.trackRow:SetScript("OnClick", toggleTrack)
    end

    if depth == 3 then
        button.header:Hide()
        button.trackRow:Show()

        local isChecked = data.isChecked or false
        button.checkbox:SetChecked(isChecked)
        button.checkbox.label:SetText(data.ButtonText or "")
        button.checkbox.label:SetFontObject(isChecked and "GameFontNormalSmall" or "GameFontHighlightSmall")
    else
        button.trackRow:Hide()
        button.header:Show()
        button.header:ClearAllPoints()
        button.header:SetPoint("BOTTOMLEFT", button, "BOTTOMLEFT", 0, 0)
        button.header:SetPoint("BOTTOMRIGHT", button, "BOTTOMRIGHT", 0, 0)
        button.header:SetText(data.ButtonText or "")
    end
end

-- Use a plain Frame as the row wrapper so the 10px top gap isn't clickable or stretched
musicScrollView:SetElementInitializer("Frame", musicInitializer)

ns.musicDataProvider = CreateTreeDataProvider()
musicScrollView:SetDataProvider(ns.musicDataProvider)

local expansions = {
    "Classic",
    "The Burning Crusade",
    "Wrath of the Lich King",
    "Cataclysm",
    "Mists of Pandaria",
    "Warlords of Draenor",
    "Legion",
    "Battle for Azeroth",
    "Shadowlands",
    "Dragonflight",
    "The War Within",
    "Midnight",
}

ns.expansionNodes = {}

-- for _, expansionName in ipairs(expansions) do
--     local node = ns.musicDataProvider:Insert({ ButtonText = expansionName })
--     node:SetCollapsed(true)
--     ns.expansionNodes[expansionName] = node
-- end

local subCategories = {
    "Zones & Regions",
    "Cities & Hubs",
    "Dungeons & Raids",
    "Taverns & Inns",
    "Cinematics",
    "PvP & Battlegrounds",
}

for _, expansionName in ipairs(expansions) do
    local expNode = ns.musicDataProvider:Insert({ ButtonText = expansionName })
    expNode:SetCollapsed(true)
    ns.expansionNodes[expansionName] = {}

    for _, categoryName in ipairs(subCategories) do
        local catNode = expNode:Insert({ ButtonText = categoryName })
        catNode:SetCollapsed(true)
        ns.expansionNodes[expansionName][categoryName] = catNode
    end
end

local classicCinematics = ns.expansionNodes["Classic"]["Cinematics"]
classicCinematics:Insert({ ButtonText = "Legends of Azeroth (Intro)", isChecked = false })
classicCinematics:Insert({ ButtonText = "The Shattering", isChecked = false })


ns.mountMusicSettingsContainer:Layout()
musicScrollBoxInnerContainer:Layout()
