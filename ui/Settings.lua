local addonName, ns = ...

-- Default values. Add new settings here and they'll be filled in for existing users automatically.
ns.defaultSettings = {
    enabled        = true,  -- master on/off for the addon
    mountDelay     = 2,     -- seconds after mounting before music starts
    autoplay       = true,  -- keep playing the next song while still mounted
    shuffle        = false, -- pick songs randomly instead of in order
    stopOnDismount = true,  -- stop the music as soon as you dismount
}

local db
local listeners = {}

-- Read a setting anywhere in the addon: ns.GetSetting("mountDelay")
function ns.GetSetting(key)
    if db and db[key] ~= nil then
        return db[key]
    end
    return ns.defaultSettings[key]
end

-- Change a setting and notify anything listening for changes
function ns.SetSetting(key, value)
    if not db then return end
    db[key] = value
    for _, callback in ipairs(listeners) do
        callback(key, value)
    end
end

function ns.OnSettingChanged(callback)
    table.insert(listeners, callback)
end

local loader = CreateFrame("Frame")
loader:RegisterEvent("ADDON_LOADED")
loader:SetScript("OnEvent", function(self, _, loadedAddon)
    if loadedAddon ~= addonName then return end

    MountMusicDB = MountMusicDB or {}
    MountMusicDB.settings = MountMusicDB.settings or {}
    db = MountMusicDB.settings

    for key, value in pairs(ns.defaultSettings) do
        if db[key] == nil then
            db[key] = value
        end
    end

    self:UnregisterEvent("ADDON_LOADED")
end)
