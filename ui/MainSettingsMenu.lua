local _, ns                = ...

ns.mountMusicSettingsFrame = CreateFrame("Frame", nil, UIParent, "SettingsFrameTemplate")
local mmFrameWidth         = 800
local mmFrameHeight        = 600

-- Set Title of the Mount Music setting frame
local title                = ns.mountMusicSettingsFrame:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
title:SetPoint("TOP", 0, -4)
title:SetJustifyH("CENTER")
title:SetText("Mount Music Settings")
local file, _, flags = title:GetFont()
title:SetFont(file, 14, flags)

ns.mountMusicSettingsFrame:SetPoint("CENTER")
ns.mountMusicSettingsFrame:SetSize(mmFrameWidth, mmFrameHeight)

-- Make frame movable
ns.mountMusicSettingsFrame:SetMovable(true)
ns.mountMusicSettingsFrame:EnableMouse(true)
ns.mountMusicSettingsFrame:RegisterForDrag("LeftButton")
ns.mountMusicSettingsFrame:SetScript("OnDragStart", ns.mountMusicSettingsFrame.StartMoving)
ns.mountMusicSettingsFrame:SetScript("OnDragStop", ns.mountMusicSettingsFrame.StopMovingOrSizing)
ns.mountMusicSettingsFrame:SetResizable(false)

-- Create the inset container
ns.tabPageContent = CreateFrame("Frame", nil, ns.mountMusicSettingsFrame, "InsetFrameTemplate")
-- Tip: Give the top a -24 offset if you don't want the inset border overlapping the title bar
ns.tabPageContent:SetPoint("TOPLEFT", 6, -24)
ns.tabPageContent:SetPoint("BOTTOMRIGHT", -6, 6)

local bg = ns.tabPageContent:CreateTexture(nil, "BACKGROUND")
bg:SetPoint("TOPLEFT", 3, -3)
bg:SetPoint("BOTTOMRIGHT", -3, 3)
bg:SetTexture("Interface\\Collections\\CollectionsBackgroundTile", true, true)
bg:SetHorizTile(true)
bg:SetVertTile(true)

-------------------------------------------------------------------------------
-- Side Tabs & Content Pages
-------------------------------------------------------------------------------

-- Define your tabs (using numeric FileDataIDs or texture paths for icons)
local tabConfigs = {
    { key = "mounts",   icon = 132372, tooltip = "Mount Music Selection" }, -- Ability_Mount_RidingHorse
    -- { key = "playlist", icon = 134331, tooltip = "Custom Playlist" },       -- INV_Misc_Note_01
    { key = "general",  icon = 134063, tooltip = "General Settings" },      -- INV_Misc_Gear_01
}

ns.sideTabs = {}
ns.tabPages = {}

-- Function to switch active tab and show its matching page
function ns:SelectTab(selectedIndex)
    for i, tab in ipairs(self.sideTabs) do
        local isSelected = (i == selectedIndex)
        tab:SetChecked(isSelected)
        if tab.SelectedTexture then
            tab.SelectedTexture:SetShown(isSelected)
        end
        self.tabPages[i]:SetShown(isSelected)
    end
end

for i, config in ipairs(tabConfigs) do
    -- Create the side tab button attached to the main frame
    ns.tab = CreateFrame("CheckButton", nil, ns.mountMusicSettingsFrame, "LargeSideTabButtonTemplate")
    ns.tab:SetID(i)

    -- Set the icon
    if ns.tab.Icon then
        ns.tab.Icon:SetTexture(config.icon)
    else
        local icon = ns.tab:CreateTexture(nil, "ARTWORK")
        icon:SetSize(24, 24)
        icon:SetPoint("CENTER", -2, 0)
        icon:SetTexture(config.icon)
        ns.tab.Icon = icon
    end

    -- Anchor to the outside right edge of mountMusicSettingsFrame
    if i == 1 then
        ns.tab:SetPoint("TOPLEFT", ns.mountMusicSettingsFrame, "TOPRIGHT", -2, -40)
    else
        ns.tab:SetPoint("TOP", ns.sideTabs[i - 1], "BOTTOM", 0, -4)
    end

    -- Click & Tooltip handlers
    ns.tab:SetScript("OnClick", function(self)
        ns:SelectTab(self:GetID())
    end)
    ns.tab:SetScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
        GameTooltip:SetText(config.tooltip, 1, 1, 1)
        GameTooltip:Show()
    end)
    ns.tab:SetScript("OnLeave", function()
        GameTooltip:Hide()
    end)

    -- Create the content page parented to the inset so widgets sit on top of the parchment
    local page = CreateFrame("Frame", nil, ns.tabPageContent)
    page:SetPoint("TOPLEFT", 6, -6)
    page:SetPoint("BOTTOMRIGHT", -6, 6)
    page:Hide()

    ns.sideTabs[i] = ns.tab
    ns.tabPages[i] = page
    -- Also store by key so you can easily build widgets on ns.tabPages.mounts, etc.
    ns.tabPages[config.key] = page
end

-- Activate the first tab by default
ns:SelectTab(1)
