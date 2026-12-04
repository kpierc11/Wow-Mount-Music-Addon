local _, ns = ...

ns.selectedMount = {
    MountName = nil,
    MountIcon = nil,
    MountID = nil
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
ns.mountScrollBoxContainer:SetSize(295, 540)
ns.mountScrollBoxContainer.layoutIndex = 2

ns.searchFilterMountBoxContainer = CreateFrame("Frame", nil, ns.mountScrollBoxContainer, "VerticalLayoutFrame")
ns.searchFilterMountBoxContainer:SetAllPoints()
ns.searchFilterMountBoxContainer.spacing = 5
ns.searchFilterMountBoxContainer.leftPadding = 25
ns.searchFilterMountBoxContainer.rightPadding = 12
ns.searchFilterMountBoxContainer.topPadding = 30
ns.searchFilterMountBoxContainer.bottomPadding = 12


local titleRowContainer = CreateFrame("Frame", nil, ns.searchFilterMountBoxContainer)
titleRowContainer:SetSize(300, 24)
titleRowContainer.layoutIndex = 1
titleRowContainer.align = "center"


local boxTitle = CreateFrame("Frame", nil, titleRowContainer)
boxTitle:SetAllPoints()


local title = boxTitle:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
title:SetPoint("CENTER", boxTitle, "CENTER", 0, 0)
title:SetText("Mount Selection")


ns.mountScrollBox = CreateFrame("Frame", nil, ns.searchFilterMountBoxContainer, "WowScrollBoxList")
ns.mountScrollBox:SetSize(230, 350)
ns.mountScrollBox.layoutIndex = 3
ns.mountScrollBox.topPadding = 10
ns.mountScrollBox.align = "TOP"

local ScrollBar = CreateFrame("EventFrame", nil, ns.mountScrollBoxContainer, "MinimalScrollBar")
ScrollBar:SetPoint("TOPLEFT", ns.mountScrollBox, "TOPRIGHT", 50, 0)
ScrollBar:SetPoint("BOTTOMLEFT", ns.mountScrollBox, "BOTTOMRIGHT", 50, 0)

local ScrollView = CreateScrollBoxListLinearView()
ScrollUtil.InitScrollBoxListWithScrollBar(ns.mountScrollBox, ScrollBar, ScrollView)

local previousMountButton = nil

local function Initializer(button, data)
    if not button.initialized then
        button.initialized = true

        button.bg = CreateFrame("Frame", nil, button, "InsetFrameTemplate")
        button.bg:SetAllPoints(button)

        button.iconBtn = CreateFrame("Button", nil, button)
        button.iconBtn:SetSize(40, 40)
        button.iconBtn:SetPoint("LEFT", button, "LEFT", 5, 0)

        button.icon = button.iconBtn:CreateTexture(nil, "ARTWORK")
        button.icon:SetAllPoints(button.iconBtn)

        button.text = button:CreateFontString(nil, "OVERLAY", "GameFontNormal")
        button.text:SetPoint("LEFT", button, "LEFT", 60, 0)
        button.text:SetPoint("RIGHT", button, "RIGHT", -10, 0) -- Prevents text overflow
        button.text:SetWordWrap(true)
        button.text:SetJustifyH("LEFT")
        button.text:SetJustifyV("MIDDLE")

        local highlightText = button:CreateTexture(nil, "OVERLAY")
        highlightText:SetAtlas("PetList-ButtonHighlight", false)
        highlightText:SetBlendMode("ADD")
        highlightText:SetAllPoints(button)
        button:SetHighlightTexture(highlightText, "ADD")

        local selectedTex = button:CreateTexture(nil, "OVERLAY")
        selectedTex:SetAtlas("PetList-ButtonHighlight", false)
        selectedTex:SetBlendMode("ADD")
        selectedTex:SetAllPoints(button)
        selectedTex:Hide()
        button.selectedTex = selectedTex

        button:SetScript("OnClick", function(self)
            local isSelected = self.selectedTex:IsShown()
            ns.selectedMountTitle:SetText(self.data.MountName)
            ns.selectedMount.MountName = self.data.MountName
            ns.selectedMount.MountIcon = self.data.Icon
            ns.selectedMount.MountID = self.data.MountID

            if previousMountButton then
                previousMountButton.selectedTex:SetShown(false)
            end

            self.selectedTex:SetShown(not isSelected)
            previousMountButton = not isSelected and self or nil
        end)
    end

    -- if data.IsCollected then
    --     button:Enable()
    --     button.icon:SetDesaturated(false)
    --     button.icon:SetVertexColor(1, 1, 1, 1)
    --     button.text:SetTextColor(1, 0.82, 0) -- Standard GameFontNormal gold
    -- else
    --     button:Disable()
    --     button.icon:SetDesaturated(true)
    --     button.icon:SetVertexColor(0.35, 0.35, 0.35, 1)
    --     button.text:SetTextColor(0.5, 0.5, 0.5)
    -- end

    button.data = data
    button.icon:SetTexture(data.Icon)
    button.text:SetText(data.MountName)
end

ScrollView:SetElementInitializer("Button", Initializer)
ScrollView:SetElementExtent(50)
