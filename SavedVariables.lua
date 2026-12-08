local addonName, ns = ...

ns.onLoad = {}

local frame = CreateFrame("Frame")
frame:RegisterEvent("ADDON_LOADED")
frame:SetScript("OnEvent", function(self, _, loadedName)
    if loadedName ~= addonName then return end

    SelectedMountMusicValues = SelectedMountMusicValues or {}
    SelectedDruidFormMusicValues = SelectedDruidFormMusicValues or {}
    MountMusicSettings = MountMusicSettings or {}
    MountMusicSettings.settings = MountMusicSettings.settings or {}
    MountMusicSettings.minimap = MountMusicSettings.minimap or {}

    for _, callback in ipairs(ns.onLoad) do
        callback()
    end

    self:UnregisterEvent("ADDON_LOADED")
end)