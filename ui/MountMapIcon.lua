-- Load LibDBIcon
local LDBIcon = LibStub("LibDBIcon-1.0")

mountMusicSettingsFrame:Hide()

-- Set the data to be passed to the dataProvider.
-- Need to set this here so it always populate the mount icons so I'm attaching it to a click event from the map icon.
allMountData = {}
local mountIDs = C_MountJournal.GetMountIDs()

function populateMountData()
    for _, id in ipairs(mountIDs) do
        local name, spellID, icon, isActive, isUsable, sourceType, isFavorite, isFactionSpecific, faction, shouldHideOnChar, isCollected, mountID, isSteadyFlight =
            C_MountJournal.GetMountInfoByID(id)
        table.insert(allMountData, {
            MountID = mountID,
            MountName = name,
            Icon = icon,
            IsCollected = isCollected,
            IsUsable = isUsable,
            ShouldHide = shouldHideOnChar
        })
    end
    local dataProvider = CreateDataProvider(allMountData)
    mountScrollBox:SetDataProvider(dataProvider)
end

-- Create a basic minimap button (no LDB)
local button = {
    icon = "Interface\\Icons\\ability_mount_ridinghorse",
    -- What happens when the minimap icon is clicked
    OnClick = function(_, button)
        if mountMusicSettingsFrame:IsShown() then
            mountMusicSettingsFrame:Hide()
        else
            mountMusicSettingsFrame:Show()
            populateMountData()
        end
    end,
    -- Tooltip text
    OnTooltipShow = function(tooltip)
        tooltip:AddLine("Mount Music")
        tooltip:AddLine("Click to open settings.", 1, 1, 1)
    end,
}

-- Register it with LibDBIcon directly
LDBIcon:Register("MountMusic", button, MountMusicDB.minimap)


local minibtn = CreateFrame("Button", nil, Minimap)
minibtn:SetFrameLevel(8)
minibtn:SetSize(32, 32)
minibtn:SetMovable(true)

minibtn:SetNormalTexture("Interface/COMMON/Indicator-Yellow.png")
minibtn:SetPushedTexture("Interface/COMMON/Indicator-Yellow.png")
minibtn:SetHighlightTexture("Interface/COMMON/Indicator-Yellow.png")
