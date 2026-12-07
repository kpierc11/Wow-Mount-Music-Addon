local _, ns = ...

local musicScrollBoxContainer = CreateFrame("Frame", nil, ns.mountMusicSettingsContainer, "CollectionsBackgroundTemplate")
musicScrollBoxContainer:SetSize(410, 540)
musicScrollBoxContainer.layoutIndex = 2


-- ScrollBox inner container for padding and spacing (Vertical stack)
local musicScrollBoxInnerContainer = CreateFrame("Frame", nil, musicScrollBoxContainer, "VerticalLayoutFrame")
musicScrollBoxInnerContainer:SetAllPoints()
musicScrollBoxInnerContainer.spacing = 6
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

local mountInfoContainer = CreateFrame("Frame", nil, musicScrollBoxInnerContainer, "VerticalLayoutFrame")
mountInfoContainer.spacing = 0
mountInfoContainer.layoutIndex = 2
mountInfoContainer.leftPadding = 5

local tooltipBackdrop = {
    bgFile = "Interface\\Tooltips\\UI-Tooltip-Background",
    edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border",
    tile = true,
    tileSize = 16,
    edgeSize = 12,
    insets = { left = 3, right = 3, top = 3, bottom = 3 },
}

local mountHeadingWrapper = CreateFrame("Frame", nil, mountInfoContainer, "BackdropTemplate")
mountHeadingWrapper:SetSize(120, 26)
mountHeadingWrapper.layoutIndex = 1
mountHeadingWrapper.align = "left"

local mountTitleHeading = mountHeadingWrapper:CreateFontString(nil, "OVERLAY", "GameFontNormalMed1")
mountTitleHeading:SetPoint("LEFT", 2, 0)
mountTitleHeading:SetText("Selected Mount:")

local mountNameWrapper = CreateFrame("Frame", nil, mountInfoContainer, "BackdropTemplate")
mountNameWrapper:SetWidth(300)
mountNameWrapper.layoutIndex = 2
mountNameWrapper.align = "center"
mountNameWrapper:SetBackdrop(tooltipBackdrop)
mountNameWrapper:SetBackdropColor(0, 0, 0, 0.8)
mountNameWrapper:SetBackdropBorderColor(0.6, 0.6, 0.6, 1)

ns.selectedMountTitle = mountNameWrapper:CreateFontString(nil, "OVERLAY", "GameFontNormalMed1")
ns.selectedMountTitle:SetPoint("LEFT", 8, 0)
ns.selectedMountTitle:SetJustifyH("LEFT")
ns.selectedMountTitle:SetWordWrap(true)
ns.selectedMountTitle:SetText("None")

mountNameWrapper:SetHeight(math.max(26, ns.selectedMountTitle:GetStringHeight() + 12))

mountInfoContainer:Layout()
musicScrollBoxInnerContainer:Layout()


--ScrollBox for the music selection--
ns.musicScrollBox = CreateFrame("Frame", nil, musicScrollBoxInnerContainer, "WowScrollBoxList")
ns.musicScrollBox.layoutIndex = 4
ns.musicScrollBox.align = "TOP"
ns.musicScrollBox.topPadding = 2
ns.musicScrollBox:SetSize(360, 380)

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

local radioButtons = {}

local currentSongPlaying = nil


local function OnRadioClick(self)
    for _, btn in ipairs(radioButtons) do
        btn:SetChecked(btn == self)
    end

    local mount = ns.selectedMount
    if mount and mount.MountID then
        SelectedMountMusicValues[mount.MountID] = self.value
    end
end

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

        button.trackRow = CreateFrame("Button", nil, button)
        button.trackRow:SetAllPoints(button)
        button.trackRow:SetHighlightTexture("Interface\\QuestFrame\\UI-QuestTitleHighlight", "ADD")
        button.trackRow:SetHeight(depth3Height)

        button.radio = CreateFrame("CheckButton", nil, button.trackRow, "UIRadioButtonTemplate")
        button.radio:SetPoint("LEFT", 0, 0)
        button.radio:SetScript("OnClick", OnRadioClick)
        table.insert(radioButtons, button.radio)


        button.playSampleButton = CreateFrame("Button", nil, button.trackRow, "UIPanelButtonGrayTemplate")
        button.playSampleButton:SetSize(30, 20)
        button.playSampleButton:SetPoint("RIGHT", -5, 0)
        button.playSampleButton:SetScript("OnClick", function(self)
            if self.value == currentSongPlaying then
                StopMusic()
                self:SetButtonState("PUSHED", false)
                self.Icon:SetPoint("CENTER", 1, 0)
                self.Icon:SetVertexColor(1, 1, 1)
                return
            end

            if self.value then
                StopMusic()
                PlayMusic(self.value)
                currentSongPlaying = self.value
                self:SetButtonState("PUSHED", true)
                self.Icon:SetPoint("CENTER", 0, -1.0)
                self.Icon:SetVertexColor(0.8, 0.8, 0.8)
            end
        end)

        local icon = button.playSampleButton:CreateTexture(nil, "OVERLAY")
        icon:SetSize(14, 14)
        icon:SetPoint("CENTER", 0, 0)
        icon:SetAtlas("common-icon-forwardarrow")
        button.playSampleButton.Icon = icon
    end


    if depth == 3 then
        button.radio.text:SetText(data.ButtonText)
        button.radio.value = data.SoundID

        local saved = ns.selectedMount and ns.selectedMount.MountID
            and SelectedMountMusicValues[ns.selectedMount.MountID]
        button.radio:SetChecked(saved ~= nil and saved == data.SoundID)

        button.playSampleButton.value = data.SoundID
        button.header:Hide()
        button.trackRow:Show()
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


ns.mountMusicSettingsContainer:Layout()
