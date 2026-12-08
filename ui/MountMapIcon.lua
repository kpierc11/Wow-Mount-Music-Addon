local _, ns = ...

-- Load LibDBIcon
local LDBIcon = LibStub("LibDBIcon-1.0")

local initialMountLoadingCompleted = false

ns.mountMusicSettingsFrame:Hide()

-- Set the data to be passed to the dataProvider.
-- Need to set this here so it always populate the mount icons so I'm attaching it to a click event from the map icon.
ns.allMountData = {}

local function populateMountData()
    local mountIDs = C_MountJournal.GetMountIDs()
    for _, id in ipairs(mountIDs) do
        local name, spellID, icon, isActive, isUsable, sourceType, isFavorite, isFactionSpecific, faction, shouldHideOnChar, isCollected, mountID, isSteadyFlight =
            C_MountJournal.GetMountInfoByID(id)

        table.insert(ns.allMountData, {
            MountID = mountID,
            MountName = name,
            Icon = icon,
            IsCollected = isCollected,
            IsUsable = isUsable,
            ShouldHide = shouldHideOnChar
        })
    end
    local dataProvider = CreateDataProvider(ns.allMountData)
    ns.mountScrollBox:SetDataProvider(dataProvider)
end


local function filterMountList(filterType)
    local filteredData = {}

    for _, mountData in ipairs(ns.allMountData) do
        if not mountData then
            return
        end

        if filterType == "collected" and mountData.IsCollected then
            table.insert(filteredData, mountData)
        elseif filterType == "notCollected" and not mountData.IsCollected then
            table.insert(filteredData, mountData)
        end
    end
    if filteredData then
        local data = CreateDataProvider(filteredData)
        ns.mountScrollBox:SetDataProvider(data)
    end
end

-- Create a basic minimap button (no LDB)
local button = {
    icon = 132372,
    -- What happens when the minimap icon is clicked
    OnClick = function(_, button)
        if ns.mountMusicSettingsFrame:IsShown() then
            ns.mountMusicSettingsFrame:Hide()
        else
            ns.mountMusicSettingsFrame:Show()
            if not initialMountLoadingCompleted then
                populateMountData()
                filterMountList("collected")
                initialMountLoadingCompleted = true
            end
        end
    end,
    -- Tooltip text
    OnTooltipShow = function(tooltip)
        tooltip:AddLine("Mount Music")
        tooltip:AddLine("Click to open settings.", 1, 1, 1)
    end,
}

-- Register once the saved settings have loaded
table.insert(ns.onLoad, function()
    LDBIcon:Register("MountMusic", button, MountMusicSettings.minimap)
end)


local minibtn = CreateFrame("Button", nil, Minimap)
minibtn:SetFrameLevel(8)
minibtn:SetSize(32, 32)
minibtn:SetMovable(true)

minibtn:SetNormalTexture("Interface/COMMON/Indicator-Yellow.png")
minibtn:SetPushedTexture("Interface/COMMON/Indicator-Yellow.png")
minibtn:SetHighlightTexture("Interface/COMMON/Indicator-Yellow.png")
