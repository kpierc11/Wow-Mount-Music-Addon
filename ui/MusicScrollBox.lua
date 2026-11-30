local _, ns = ...

-- 2. Music ScrollBox Setup
local musicScrollBoxContainer = CreateFrame("Frame", nil, ns.mountMusicSettingsContainer, "BackdropTemplate")
musicScrollBoxContainer:SetSize(330, 520)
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
ns.musicScrollBox:SetSize(270, 400)

local musicScrollBar = CreateFrame("EventFrame", nil, musicScrollBoxInnerContainer, "MinimalScrollBar")
musicScrollBar:SetPoint("TOPLEFT", ns.musicScrollBox, "TOPRIGHT", 6, 0)
musicScrollBar:SetPoint("BOTTOMLEFT", ns.musicScrollBox, "BOTTOMRIGHT", 6, 0)

local musicScrollView = CreateScrollBoxListTreeListView()
musicScrollView:SetPadding(8, 8, 6, 6, 4)

local TOP_LEVEL_HEIGHT = 32
local NESTED_HEIGHT = 22

musicScrollView:SetElementExtentCalculator(function(dataIndex, node)
    if node:GetDepth() == 1 and dataIndex > 1 then
        return TOP_LEVEL_HEIGHT
    end
    return NESTED_HEIGHT
end)

musicScrollView:SetElementIndent(15)

ScrollUtil.InitScrollBoxListWithScrollBar(ns.musicScrollBox, musicScrollBar, musicScrollView)

local function musicInitializer(button, node)
    button.node = node
    local data = node:GetData()

    if not button.initialized then
        button.initialized = true

        -- Inner clickable header anchored to the BOTTOM so extra top height acts as a clean gap
        button.header = CreateFrame("Button", nil, button, "QuestLogHeaderTemplate")
        button.header:SetHeight(22)
        button.header:SetPoint("BOTTOMLEFT", button, "BOTTOMLEFT", 0, 0)
        button.header:SetPoint("BOTTOMRIGHT", button, "BOTTOMRIGHT", 0, 0)

        button.header:SetScript("OnClick", function()
            button.node:ToggleCollapsed()
        end)
    end

    button.header:SetText(data.ButtonText)
end

-- Use a plain Frame as the row wrapper so the 10px top gap isn't clickable or stretched
musicScrollView:SetElementInitializer("Frame", musicInitializer)

ns.musicDataProvider = CreateTreeDataProvider()
musicScrollView:SetDataProvider(ns.musicDataProvider)

local topLevelDataOne = { ButtonText = "War Within" }
local topLevelDataTwo = { ButtonText = "Legion" }
local GhostElementOne = ns.musicDataProvider:Insert(topLevelDataOne)
local GhostElementTwo = ns.musicDataProvider:Insert(topLevelDataTwo)

local nestedData = { ButtonText = "Zone Music" }
GhostElementOne:Insert(nestedData)
GhostElementOne:SetCollapsed(true)

ns.mountMusicSettingsContainer:Layout()
musicScrollBoxInnerContainer:Layout()