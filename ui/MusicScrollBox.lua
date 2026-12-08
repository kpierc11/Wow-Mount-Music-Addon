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
mountInfoContainer.topPadding = 12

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
mountNameWrapper:SetSize(290, 44)
mountNameWrapper.layoutIndex = 2
mountNameWrapper.align = "center"
mountNameWrapper:SetBackdrop(tooltipBackdrop)
mountNameWrapper:SetBackdropColor(0, 0, 0, 0.8)
mountNameWrapper:SetBackdropBorderColor(0.6, 0.6, 0.6, 1)

ns.selectedMountTitle = mountNameWrapper:CreateFontString(nil, "OVERLAY", "GameFontNormalMed1")
ns.selectedMountTitle:SetPoint("TOPLEFT", 10, -6)
ns.selectedMountTitle:SetWidth(200)
ns.selectedMountTitle:SetJustifyH("LEFT")
ns.selectedMountTitle:SetWordWrap(true)
ns.selectedMountTitle:SetText("None")

local selectedSongText = mountNameWrapper:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
selectedSongText:SetPoint("TOPLEFT", ns.selectedMountTitle, "BOTTOMLEFT", 0, -2)
selectedSongText:SetWidth(200)
selectedSongText:SetJustifyH("LEFT")
selectedSongText:SetWordWrap(false)
selectedSongText:SetText("No song selected")

local playButton = CreateFrame("Button", nil, mountNameWrapper, "UIPanelButtonGrayTemplate")
playButton:SetSize(58, 22)
playButton:SetPoint("RIGHT", -8, 0)
playButton:SetText("Play")
playButton:GetFontString():ClearAllPoints()
playButton:GetFontString():SetPoint("CENTER", -7, 0)
playButton:Disable()

playButton.Icon = playButton:CreateTexture(nil, "OVERLAY")
playButton.Icon:SetSize(12, 12)
playButton.Icon:SetPoint("LEFT", playButton:GetFontString(), "RIGHT", 2, 0)
playButton.Icon:SetAtlas("common-icon-forwardarrow")
playButton.Icon:SetDesaturated(true)

local function CreateHeaderButton(text, width)
    local button = CreateFrame("Button", nil, mountNameWrapper, "UIPanelButtonGrayTemplate")
    button:SetSize(width, 22)
    button:SetText(text)
    button:Disable()
    return button
end

local randomButton = CreateHeaderButton("Random", 80)
randomButton:SetPoint("BOTTOMRIGHT", mountNameWrapper, "TOPRIGHT", 0, 2)

local clearButton = CreateHeaderButton("Clear", 66)
clearButton:SetPoint("RIGHT", randomButton, "LEFT", -8, 0)


--ScrollBox for the music selection--
ns.musicScrollBox = CreateFrame("Frame", nil, musicScrollBoxInnerContainer, "WowScrollBoxList")
ns.musicScrollBox.layoutIndex = 4
ns.musicScrollBox.align = "TOP"
ns.musicScrollBox.topPadding = 2
ns.musicScrollBox:SetSize(360, 342)

local musicScrollBar = CreateFrame("EventFrame", nil, musicScrollBoxInnerContainer, "MinimalScrollBar")
musicScrollBar:SetPoint("TOPLEFT", ns.musicScrollBox, "TOPRIGHT", 34, 40)
musicScrollBar:SetPoint("BOTTOMLEFT", ns.musicScrollBox, "BOTTOMRIGHT", 34, 0)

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


local songButtons = {}
local currentSongPlaying = nil

local function SetSongSelected(button, isSelected)
    if isSelected then
        button:LockHighlight()
    else
        button:UnlockHighlight()
    end
end

local function GetSavedSong()
    local mount = ns.selectedMount
    return mount and mount.MountID and SelectedMountMusicValues
        and SelectedMountMusicValues[mount.MountID]
end

local function SetPlaying(songID)
    currentSongPlaying = songID
    playButton:SetButtonState(songID and "PUSHED" or "NORMAL", songID ~= nil)
    playButton:SetText(songID and "Stop" or "Play")
    local shade = songID and 0.8 or 1
    playButton.Icon:SetVertexColor(shade, shade, shade)
end

local function HasSelectedMount()
    return ns.selectedMount ~= nil and ns.selectedMount.MountID ~= nil
end

-- song picked for sampling while no mount is selected
local sampleSong = nil

-- the mount's saved song, or the sample pick when no mount is selected
local function GetHighlightedSong()
    if HasSelectedMount() then
        return GetSavedSong()
    end
    return sampleSong
end

local songList, songNames

local function BuildSongCache()
    if songList then return end

    songList, songNames = {}, {}
    ns.musicDataProvider:ForEach(function(node)
        local data = node:GetData()
        if data.SoundID then
            table.insert(songList, data.SoundID)
            songNames[data.SoundID] = data.ButtonText
        end
    end, TreeDataProviderConstants.IncludeCollapsed)
end

function ns.GetSongName(songID)
    BuildSongCache()
    return songNames[songID]
end

local function RefreshSelectedMount()
    local saved = GetSavedSong()
    local highlighted = GetHighlightedSong()

    if currentSongPlaying and currentSongPlaying ~= highlighted then
        StopMusic()
        SetPlaying(nil)
    end

    local songName = highlighted and ns.GetSongName(highlighted)
    if songName and not HasSelectedMount() then
        songName = "Sample: " .. songName
    end
    selectedSongText:SetText(songName or "No song selected")
    ns.mountScrollBox:ForEachFrame(ns.UpdateMountRowSong)
    playButton:SetEnabled(highlighted ~= nil)
    playButton.Icon:SetDesaturated(highlighted == nil)
    clearButton:SetEnabled(saved ~= nil)

    -- keep the song list highlight in sync
    ns.musicScrollBox:ForEachFrame(function(frame)
        if frame.trackRow then
            SetSongSelected(frame.trackRow, highlighted ~= nil and frame.trackRow.value == highlighted)
        end
    end)

    randomButton:SetEnabled(ns.selectedMount ~= nil and ns.selectedMount.MountID ~= nil)

    mountNameWrapper:SetHeight(math.max(44,
        ns.selectedMountTitle:GetStringHeight() + selectedSongText:GetStringHeight() + 14))
end

playButton:SetScript("OnClick", function()
    if currentSongPlaying then
        StopMusic()
        SetPlaying(nil)
        return
    end

    local songID = GetHighlightedSong()
    if songID then
        PlayMusic(songID)
        SetPlaying(songID)
    end
end)

randomButton:SetScript("OnClick", function()
    local mount = ns.selectedMount
    if not (mount and mount.MountID) then return end

    BuildSongCache()
    local count = #songList
    if count == 0 then return end

    local index = math.random(count)
    if songList[index] == GetSavedSong() then
        index = index % count + 1
    end

    SelectedMountMusicValues[mount.MountID] = songList[index]
    RefreshSelectedMount()
end)

clearButton:SetScript("OnClick", function()
    local mount = ns.selectedMount
    if not (mount and mount.MountID) then return end

    SelectedMountMusicValues[mount.MountID] = nil
    RefreshSelectedMount()
end)

hooksecurefunc(ns.selectedMountTitle, "SetText", function()
    C_Timer.After(0, RefreshSelectedMount)
end)

musicScrollBoxContainer:HookScript("OnShow", RefreshSelectedMount)

-- don't leave a preview running after the window closes
musicScrollBoxContainer:HookScript("OnHide", function()
    if currentSongPlaying then
        StopMusic()
        SetPlaying(nil)
    end
end)

local function OnSongClick(self)
    if HasSelectedMount() then
        SelectedMountMusicValues[ns.selectedMount.MountID] = self.value
    else
        sampleSong = self.value
    end

    RefreshSelectedMount()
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
        button.trackRow:SetScript("OnClick", OnSongClick)
        table.insert(songButtons, button.trackRow)

        button.trackRow.text = button.trackRow:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
        button.trackRow.text:SetPoint("LEFT", 8, 0)
        button.trackRow.text:SetPoint("RIGHT", -8, 0)
        button.trackRow.text:SetJustifyH("LEFT")
        button.trackRow.text:SetWordWrap(false)
    end


    if depth == 3 then
        button.trackRow.text:SetText(data.ButtonText)
        button.trackRow.value = data.SoundID

        local highlighted = GetHighlightedSong()
        SetSongSelected(button.trackRow, highlighted ~= nil and highlighted == data.SoundID)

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

musicScrollView:SetElementInitializer("Frame", musicInitializer)

ns.musicDataProvider = CreateTreeDataProvider()
musicScrollView:SetDataProvider(ns.musicDataProvider)

-- rebuild the cache next time if songs are added or removed
ns.musicDataProvider:RegisterCallback("OnSizeChanged", function()
    songList, songNames = nil, nil
end, musicScrollBoxContainer)


ns.mountMusicSettingsContainer:Layout()
mountInfoContainer:Layout()
musicScrollBoxInnerContainer:Layout()
