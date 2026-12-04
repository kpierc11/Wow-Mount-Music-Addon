local _, ns = ...

local generalSettingsMenu = CreateFrame("Frame", nil, ns.tabPageContent, "HorizontalLayoutFrame")
generalSettingsMenu:SetPoint("CENTER")
generalSettingsMenu:Hide()

ns.tabPages[2] = generalSettingsMenu

generalSettingsMenu.spacing = 30
generalSettingsMenu.leftPadding = 12
generalSettingsMenu.rightPadding = 20
generalSettingsMenu.topPadding = 20
generalSettingsMenu.bottomPadding = 12

local generalSettingsInnerContainer = CreateFrame("Frame", nil, generalSettingsMenu, "CollectionsBackgroundTemplate")
generalSettingsInnerContainer:SetSize(740, 540)
generalSettingsInnerContainer.layoutIndex = 1

-- ---------------------------------------------------------------------------
-- Control builders
-- ---------------------------------------------------------------------------

local function AddTooltip(frame, title, description)
    frame:SetScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
        GameTooltip:SetText(title, 1, 1, 1)
        GameTooltip:AddLine(description, nil, nil, nil, true)
        GameTooltip:Show()
    end)
    frame:SetScript("OnLeave", GameTooltip_Hide)
end

local function CreateCheckbox(parent, key, label, description)
    local checkbox = CreateFrame("CheckButton", nil, parent, "UICheckButtonTemplate")
    local text = checkbox.Text or checkbox.text
    text:SetFontObject("GameFontHighlight")
    text:SetText(label)

    checkbox:SetScript("OnClick", function(self)
        ns.SetSetting(key, self:GetChecked())
    end)
    AddTooltip(checkbox, label, description)

    function checkbox:Refresh()
        self:SetChecked(ns.GetSetting(key))
    end

    return checkbox
end

local function CreateSlider(parent, key, label, description, minValue, maxValue, step, formatValue)
    local holder = CreateFrame("Frame", nil, parent)
    holder:SetSize(320, 44)

    local title = holder:CreateFontString(nil, "ARTWORK", "GameFontHighlight")
    title:SetPoint("TOPLEFT", 4, 0)
    title:SetText(label)

    local slider = CreateFrame("Frame", nil, holder, "MinimalSliderWithSteppersTemplate")
    slider:SetPoint("TOPLEFT", title, "BOTTOMLEFT", 0, -8)
    slider:SetWidth(260)

    local formatters = {
        [MinimalSliderWithSteppersMixin.Label.Right] = formatValue,
    }
    local steps = (maxValue - minValue) / step
    slider:Init(ns.GetSetting(key), minValue, maxValue, steps, formatters)

    slider:RegisterCallback(MinimalSliderWithSteppersMixin.Event.OnValueChanged, function(_, value)
        ns.SetSetting(key, value)
    end, holder)

    AddTooltip(holder, label, description)

    function holder:Refresh()
        slider:SetValue(ns.GetSetting(key))
    end

    return holder
end

-- ---------------------------------------------------------------------------
-- Layout
-- ---------------------------------------------------------------------------

local header = generalSettingsInnerContainer:CreateFontString(nil, "ARTWORK", "GameFontNormalLarge2")
header:SetPoint("TOPLEFT", 28, -50)
header:SetText("General Settings")

local controls = {
    CreateCheckbox(generalSettingsInnerContainer, "enabled",
        "Enable addon",
        "Turn mount music on or off without disabling the addon."),

    CreateCheckbox(generalSettingsInnerContainer, "autoplay",
        "Autoplay while mounted",
        "When a song ends, start the next one as long as you're still mounted."),

    CreateCheckbox(generalSettingsInnerContainer, "shuffle",
        "Shuffle songs",
        "Play your selected songs in a random order."),

    CreateCheckbox(generalSettingsInnerContainer, "stopOnDismount",
        "Stop music when dismounting",
        "Stop the current song as soon as you get off your mount."),

    CreateSlider(generalSettingsInnerContainer, "mountDelay",
        "Delay before music starts",
        "How long to wait after mounting before the music begins.",
        0, 10, 0.5,
        function(value) return string.format("%.1f sec", value) end),
}

local previous = header
for i, control in ipairs(controls) do
    local gap = (i == 1) and -16 or -10
    control:SetPoint("TOPLEFT", previous, "BOTTOMLEFT", (previous == header) and -4 or 0, gap)
    previous = control
end

-- Saved values aren't loaded until ADDON_LOADED, so sync the controls whenever the page opens
generalSettingsMenu:HookScript("OnShow", function()
    for _, control in ipairs(controls) do
        control:Refresh()
    end
end)