local container = CreateFrame("Frame", nil, mountMusicSettingsFrame, "HorizontalLayoutFrame")
container:SetPoint("CENTER")

-- Configure padding and spacing via key-values
container.spacing = 10       -- Space in pixels between child frames
container.leftPadding = 12   -- Inner padding on the left
container.rightPadding = 12  -- Inner padding on the right
container.topPadding = 20    -- Inner padding on the top
container.bottomPadding = 12 -- Inner padding on the bottom

mountScrollBoxContainer = CreateFrame("Frame", nil, container, "DialogBorderDarkTemplate")
mountScrollBoxContainer:SetSize(380, 480)
mountScrollBoxContainer:SetAllPoints()
mountScrollBoxContainer.layoutIndex = 1
mountScrollBoxContainer.align = "center"


searchFilterMountBoxContainer = CreateFrame("Frame", nil, mountScrollBoxContainer, "VerticalLayoutFrame")
searchFilterMountBoxContainer:SetAllPoints()

-- Configure padding and spacing via key-values
searchFilterMountBoxContainer.spacing = 20       -- Space in pixels between child frames
searchFilterMountBoxContainer.leftPadding = 20   -- Inner padding on the left
searchFilterMountBoxContainer.rightPadding = 12  -- Inner padding on the right
searchFilterMountBoxContainer.topPadding = 10    -- Inner padding on the top
searchFilterMountBoxContainer.bottomPadding = 12 -- Inner padding on the bottom


mountScrollBox = CreateFrame("Frame", nil, searchFilterMountBoxContainer, "WowScrollBoxList")
mountScrollBox:SetAllPoints()
mountScrollBox:SetSize(300, 400)
mountScrollBox.layoutIndex = 2
mountScrollBox.align = "TOP"

local ScrollBar = CreateFrame("EventFrame", nil, mountScrollBoxContainer, "MinimalScrollBar")
ScrollBar:SetPoint("TOPLEFT", mountScrollBox, "TOPRIGHT", 20, 0)
ScrollBar:SetPoint("BOTTOMLEFT", mountScrollBox, "BOTTOMRIGHT", 20, 0)


local ScrollView = CreateScrollBoxListLinearView()
ScrollUtil.InitScrollBoxListWithScrollBar(mountScrollBox, ScrollBar, ScrollView)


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
        button.text:SetPoint("LEFT", button.iconBtn, "LEFT", -45, 0)
        button.text:SetPoint("LEFT", button, "LEFT", 60, 0)
        button.text:SetWordWrap(true)
        button.text:SetJustifyH("LEFT")
        button.text:SetJustifyV("MIDDLE")

        button:SetHighlightTexture("Interface\\FriendsFrame\\UI-FriendsFrame-HighlightBar-Blue", "ADD")

        local selectedTex = button:CreateTexture(nil, "OVERLAY")
        selectedTex:SetTexture("Interface\\FriendsFrame\\UI-FriendsFrame-HighlightBar-Blue")
        selectedTex:SetBlendMode("ADD")
        selectedTex:SetAllPoints(button)
        selectedTex:Hide()
        button.selectedTex = selectedTex

        if not data.IsCollected then
            button:Disable()
            button.icon:SetDesaturated(true)
            button.icon:SetVertexColor(0.35, 0.35, 0.35, 1) -- Darkened greyscale
            button.text:SetTextColor(0.5, 0.5, 0.5)         -- Muted grey text
        end

        -- if IsMounted() then
        --     local selectedTex = button:CreateTexture(nil, "OVERLAY")
        --     selectedTex:SetTexture("Interface\\FriendsFrame\\UI-FriendsFrame-HighlightBar-Blue")
        --     selectedTex:SetBlendMode("ADD")
        --     selectedTex:SetAllPoints(button)
        --     selectedTex:Hide()
        --     button.selectedTex = selectedTex
        -- end


        button:SetScript("OnClick", function(self)
            local isSelected = self.selectedTex:IsShown()
            if not isSelected then
                self.selectedTex:SetShown(true)
            else
                self.selectedTex:SetShown(false)
            end
        end)
    end

    button.data = data
    button.icon:SetTexture(data.Icon)
    button.text:SetText(data.MountName)
end

-- Set the template for the buttons and define the initializer callback.
-- I set the template type to button so I can define the background in the initialzer function.
ScrollView:SetElementInitializer("button", Initializer)
ScrollView:SetElementExtent(50)



local musicScrollBoxContainer = CreateFrame("Frame", nil, container, "DialogBorderDarkTemplate")
musicScrollBoxContainer:SetSize(330, 480)
musicScrollBoxContainer:SetAllPoints()
musicScrollBoxContainer.layoutIndex = 2

local musicScrollBox = CreateFrame("Frame", nil, musicScrollBoxContainer, "WowScrollBoxList")
musicScrollBox:SetAllPoints()
musicScrollBox:SetSize(300, 450)
musicScrollBox.align = "CENTER"

local musicScrollBar = CreateFrame("EventFrame", nil, musicScrollBoxContainer, "MinimalScrollBar")
musicScrollBar:SetPoint("TOPLEFT", musicScrollBox, "TOPRIGHT", 20, 0)
musicScrollBar:SetPoint("BOTTOMLEFT", musicScrollBox, "BOTTOMRIGHT", 20, 0)

local musicScrollView = CreateScrollBoxListLinearView()
ScrollUtil.InitScrollBoxListWithScrollBar(musicScrollBox, musicScrollBar, musicScrollView)


local function InitialzeMusicOptions(button, data)
    button:SetSize(160, 22)
    -- button:SetText(data.MountName)
    -- if not button.initialized then
    --     button.initialized = true

    --     button.bg = CreateFrame("Frame", nil, button, "InsetFrameTemplate")
    --     button.bg:SetAllPoints(button)

    --     button.iconBtn = CreateFrame("Button", nil, button)
    --     button.iconBtn:SetSize(40, 40)
    --     button.iconBtn:SetPoint("LEFT", button, "LEFT", 5, 0)

    --     button.icon = button.iconBtn:CreateTexture(nil, "ARTWORK")
    --     button.icon:SetAllPoints(button.iconBtn)

    --     button.text = button:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    --     button.text:SetPoint("LEFT", button.iconBtn, "LEFT", -45, 0)
    --     button.text:SetPoint("LEFT", button, "LEFT", 60, 0)
    --     button.text:SetWordWrap(true)
    --     button.text:SetJustifyH("LEFT")
    --     button.text:SetJustifyV("MIDDLE")

    --     button:SetHighlightTexture("Interface\\FriendsFrame\\UI-FriendsFrame-HighlightBar-Blue", "ADD")

    --     local selectedTex = button:CreateTexture(nil, "OVERLAY")
    --     selectedTex:SetTexture("Interface\\FriendsFrame\\UI-FriendsFrame-HighlightBar-Blue")
    --     selectedTex:SetBlendMode("ADD")
    --     selectedTex:SetAllPoints(button)
    --     selectedTex:Hide()
    --     button.selectedTex = selectedTex
end

musicScrollView:SetElementInitializer("SettingsExpandableSectionTemplate", InitialzeMusicOptions)
musicScrollView:SetElementExtent(50)


local musicButtonContainer = CreateFrame("Frame", nil, musicScrollBox, "VerticalLayoutFrame")
musicButtonContainer:SetAllPoints()
musicButtonContainer:SetSize(300, 450)

-- Configure padding and spacing via key-values
musicButtonContainer.spacing = 10       -- Space in pixels between child frames
musicButtonContainer.leftPadding = 12   -- Inner padding on the left
musicButtonContainer.rightPadding = 12  -- Inner padding on the right
musicButtonContainer.topPadding = 20    -- Inner padding on the top
musicButtonContainer.bottomPadding = 12 -- Inner padding on the bottom

local expandableButton = CreateFrame("Button", nil, musicButtonContainer, "SettingsExpandableSectionTemplate")
expandableButton:SetSize(160, 22)
expandableButton.layoutIndex = 1
expandableButton.align = "top"

for key in pairs(expandableButton) do
    print(key)
end

container:Layout()
musicButtonContainer:Layout()
