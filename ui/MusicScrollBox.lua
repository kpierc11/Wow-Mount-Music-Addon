local _, ns = ...

local musicScrollBoxContainer = CreateFrame("Frame", nil, ns.mountMusicSettingsContainer, "CollectionsBackgroundTemplate")
musicScrollBoxContainer:SetSize(410, 540)
musicScrollBoxContainer.layoutIndex = 2


-- ScrollBox inner container for padding and spacing (Vertical stack)
local musicScrollBoxInnerContainer = CreateFrame("Frame", nil, musicScrollBoxContainer, "VerticalLayoutFrame")
musicScrollBoxInnerContainer:SetAllPoints()
musicScrollBoxInnerContainer.spacing = 6 -- Vertical gap between "Song Selection" and the mount row
musicScrollBoxInnerContainer.leftPadding = 25
musicScrollBoxInnerContainer.rightPadding = 12
musicScrollBoxInnerContainer.topPadding = 30
musicScrollBoxInnerContainer.bottomPadding = 12

-- Row 1: Song Selection title
local titleContainer = CreateFrame("Frame", nil, musicScrollBoxInnerContainer)
titleContainer:SetSize(150, 24)
titleContainer.align = "center"
titleContainer.layoutIndex = 1

local title = titleContainer:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge2")
title:SetPoint("CENTER")
title:SetText("Song Selection")

-- Row 2: Horizontal group for "Selected Mount:" + "A mount"
local mountInfoContainer = CreateFrame("Frame", nil, musicScrollBoxInnerContainer, "HorizontalLayoutFrame")
mountInfoContainer.spacing = 20 -- Horizontal space between label and mount name
mountInfoContainer.layoutIndex = 2
mountInfoContainer.leftPadding = 10

local mountHeadingWrapper = CreateFrame("Frame", nil, mountInfoContainer)
mountHeadingWrapper:SetSize(105, 20)
mountHeadingWrapper.layoutIndex = 1
mountHeadingWrapper.align = "center"

local mountTitleHeading = mountHeadingWrapper:CreateFontString(nil, "OVERLAY", "GameFontNormalMed2")
mountTitleHeading:SetPoint("LEFT")
mountTitleHeading:SetText("Selected Mount:")

local mountNameWrapper = CreateFrame("Frame", nil, mountInfoContainer)
mountNameWrapper:SetSize(150, 18)
mountNameWrapper.layoutIndex = 2
mountNameWrapper.align = "center"

ns.selectedMountTitle = mountNameWrapper:CreateFontString(nil, "OVERLAY", "GameFontNormalMed1")
ns.selectedMountTitle:SetPoint("LEFT")
ns.selectedMountTitle:SetText("None")

-- Trigger layout calculations from innermost to outermost
mountInfoContainer:Layout()
musicScrollBoxInnerContainer:Layout()


--ScrollBox for the music selection--
ns.musicScrollBox = CreateFrame("Frame", nil, musicScrollBoxInnerContainer, "WowScrollBoxList")
ns.musicScrollBox.layoutIndex = 4
ns.musicScrollBox.align = "TOP"
ns.musicScrollBox.topPadding = 2
ns.musicScrollBox:SetSize(360, 420)

local musicScrollBar = CreateFrame("EventFrame", nil, musicScrollBoxInnerContainer, "MinimalScrollBar")
musicScrollBar:SetPoint("TOPLEFT", ns.musicScrollBox, "TOPRIGHT", 35, 40)
musicScrollBar:SetPoint("BOTTOMLEFT", ns.musicScrollBox, "BOTTOMRIGHT", 35, 0)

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

local previousSelectedSong = nil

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
            button.checkbox.label:SetFontObject(currentData.isChecked and "GameFontNormalSmall" or
            "GameFontHighlightSmall")
            if previousSelectedSong and previousSelectedSong ~= button then
                previousSelectedSong.checkbox:SetChecked(false)
            end
            previousSelectedSong = button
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
