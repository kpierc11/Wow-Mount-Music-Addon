local _, ns = ...

ns.selectedMount = {
    MountName = nil,
    MountIcon = nil,
    MountID = nil,
}

ns.mountMusicSettingsContainer = CreateFrame("Frame", nil, ns.tabPageContent, "HorizontalLayoutFrame")
ns.mountMusicSettingsContainer:SetPoint("CENTER")

ns.tabPages[1] = ns.mountMusicSettingsContainer

ns.mountMusicSettingsContainer.spacing = 30
ns.mountMusicSettingsContainer.leftPadding = 12
ns.mountMusicSettingsContainer.rightPadding = 20
ns.mountMusicSettingsContainer.topPadding = 20
ns.mountMusicSettingsContainer.bottomPadding = 12

ns.mountScrollBoxContainer = CreateFrame("Frame", nil, ns.mountMusicSettingsContainer, "CollectionsBackgroundTemplate")
ns.mountScrollBoxContainer:SetSize(320, 540)
ns.mountScrollBoxContainer.layoutIndex = 2

ns.searchFilterMountBoxContainer = CreateFrame("Frame", nil, ns.mountScrollBoxContainer, "VerticalLayoutFrame")
ns.searchFilterMountBoxContainer:SetAllPoints()
ns.searchFilterMountBoxContainer.spacing = 5
ns.searchFilterMountBoxContainer.leftPadding = 25
ns.searchFilterMountBoxContainer.rightPadding = 12
ns.searchFilterMountBoxContainer.topPadding = 30
ns.searchFilterMountBoxContainer.bottomPadding = 12


local titleRowContainer = CreateFrame("Frame", nil, ns.searchFilterMountBoxContainer)
titleRowContainer:SetSize(320, 24)
titleRowContainer.layoutIndex = 1
titleRowContainer.align = "center"


local boxTitle = CreateFrame("Frame", nil, titleRowContainer)
boxTitle:SetAllPoints()


local title = boxTitle:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
title:SetPoint("CENTER", boxTitle, "CENTER", 0, 0)
title:SetText("Mount Selection")


ns.mountScrollBox = CreateFrame("Frame", nil, ns.searchFilterMountBoxContainer, "WowScrollBoxList")
ns.mountScrollBox:SetSize(250, 350)
ns.mountScrollBox.layoutIndex = 3
ns.mountScrollBox.topPadding = 10
ns.mountScrollBox.align = "TOP"

local ScrollBar = CreateFrame("EventFrame", nil, ns.mountScrollBoxContainer, "MinimalScrollBar")
ScrollBar:SetPoint("TOPLEFT", ns.mountScrollBox, "TOPRIGHT", 55, 0)
ScrollBar:SetPoint("BOTTOMLEFT", ns.mountScrollBox, "BOTTOMRIGHT", 55, 0)

local ScrollView = CreateScrollBoxListLinearView()
ScrollUtil.InitScrollBoxListWithScrollBar(ns.mountScrollBox, ScrollBar, ScrollView)

local previousMountButton = nil

local function ToggleMountSelection(button)
    local data = button.data
    local isAlreadySelected = (ns.selectedMount.MountID == data.MountID)

    if isAlreadySelected then
        ns.selectedMount.MountID = nil
        ns.selectedMount.MountName = nil
        ns.selectedMount.MountIcon = nil
        ns.selectedMountTitle:SetText("")
        button.selectedTex:Hide()
        previousMountButton = nil
    else
        ns.selectedMountTitle:SetText(data.MountName)
        ns.selectedMount.MountName = data.MountName
        ns.selectedMount.MountIcon = data.Icon
        ns.selectedMount.MountID = data.MountID

        if previousMountButton then
            previousMountButton.selectedTex:Hide()
        end
        button.selectedTex:Show()
        previousMountButton = button
    end
end

local function OpenMountMenu(button)
    local data = button.data
    local _, _, _, isActive, isUsable = C_MountJournal.GetMountInfoByID(data.MountID)

    MenuUtil.CreateContextMenu(button, function(_, rootDescription)
        rootDescription:CreateTitle(data.MountName)

        if isActive then
            rootDescription:CreateButton("Dismount", function()
                Dismount()
            end)
        else
            local mountButton = rootDescription:CreateButton("Mount", function()
                C_MountJournal.SummonByID(data.MountID)
            end)
            if not isUsable then
                mountButton:SetEnabled(false)
                mountButton:SetTooltip(function(tooltip)
                    GameTooltip_SetTitle(tooltip, "Can't use this mount here")
                end)
            end
        end
    end)
end

function ns.UpdateMountRowSong(button)
    local saved = SelectedMountMusicValues and SelectedMountMusicValues[button.data.MountID]
    local songName = saved and ns.GetSongName and ns.GetSongName(saved)
    local offset = songName and 8 or 0

    button.text:ClearAllPoints()
    button.text:SetPoint("LEFT", button, "LEFT", 59, offset)
    button.text:SetPoint("RIGHT", button, "RIGHT", -10, offset)

    button.songText:SetText(songName or "")
end

local function Initializer(button, data)
    if not button.initialized then
        button.initialized = true

        button.bg = button:CreateTexture(nil, "BACKGROUND")
        button.bg:SetAllPoints(button)
        button.bg:SetAtlas("PetList-ButtonBackground", false)

        button.iconBtn = CreateFrame("Frame", nil, button)
        button.iconBtn:SetSize(44, 44)
        button.iconBtn:SetPoint("LEFT", button, "LEFT", 5, 0)

        button.icon = button.iconBtn:CreateTexture(nil, "ARTWORK")
        button.icon:SetAllPoints(button.iconBtn)

        button.iconBorder = button.iconBtn:CreateTexture(nil, "OVERLAY")
        button.iconBorder:SetAllPoints(button.iconBtn)
        button.iconBorder:SetAtlas("Collections-ItemBorder", false)

        button.text = button:CreateFontString(nil, "OVERLAY", "GameFontNormalMed1")
        button.text:SetWordWrap(false)
        button.text:SetJustifyH("LEFT")
        button.text:SetJustifyV("MIDDLE")

        button.songText = button:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        button.songText:SetPoint("LEFT", button, "LEFT", 59, -9)
        button.songText:SetPoint("RIGHT", button, "RIGHT", -10, -9)
        button.songText:SetWordWrap(false)
        button.songText:SetJustifyH("LEFT")

        local highlightText = button:CreateTexture(nil, "HIGHLIGHT")
        highlightText:SetAtlas("PetList-ButtonHighlight", false)
        highlightText:SetBlendMode("ADD")
        highlightText:SetAllPoints(button)
        button:SetHighlightTexture(highlightText, "ADD")

        local selectedTex = button:CreateTexture(nil, "OVERLAY")
        selectedTex:SetAtlas("PetList-ButtonSelect", false)
        selectedTex:SetBlendMode("ADD")
        selectedTex:SetAllPoints(button)
        selectedTex:Hide()
        button.selectedTex = selectedTex

        button:RegisterForClicks("LeftButtonUp", "RightButtonUp")
        button:SetScript("OnClick", function(self, mouseButton)
            if mouseButton == "RightButton" then
                OpenMountMenu(self)
            else
                ToggleMountSelection(self)
            end
        end)

        button:SetScript("OnEnter", function(self)
            GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
            GameTooltip:SetText(self.data.MountName, 1, 1, 1)
            local songName = self.songText:GetText()
            if songName and songName ~= "" then
                GameTooltip:AddLine("Song: " .. songName, 1, 0.82, 0, true)
            end
            GameTooltip:AddLine("Left-click to choose music for this mount", nil, nil, nil, true)
            GameTooltip:AddLine("Right-click to mount up and test it", 0.2, 1, 0.2, true)
            GameTooltip:Show()
        end)
        button:SetScript("OnLeave", GameTooltip_Hide)
    end

    button.data = data
    button.icon:SetTexture(data.Icon)
    button.text:SetText(data.MountName)
    ns.UpdateMountRowSong(button)

    local isSelected = (ns.selectedMount and ns.selectedMount.MountID == data.MountID)
    button.selectedTex:SetShown(isSelected)
    if isSelected then
        previousMountButton = button
    end

    if data.IsCollected then
        button:Enable()
        button.icon:SetDesaturated(false)
        button.icon:SetVertexColor(1, 1, 1, 1)
        button.text:SetTextColor(1, 0.82, 0)
    else
        button:Disable()
        button.icon:SetDesaturated(true)
        button.icon:SetVertexColor(0.35, 0.35, 0.35, 1)
        button.text:SetTextColor(0.5, 0.5, 0.5)
    end
end

ScrollView:SetElementInitializer("Button", Initializer)
ScrollView:SetElementExtent(58)
