local addonName, ns = ...


local alreadyMounted = false
local mountTimer = nil
local savedVolumes = nil

local function restoreAudioVolumes()
    if savedVolumes then
        SetCVar("Sound_MusicVolume", savedVolumes.music)
        SetCVar("Sound_AmbienceVolume", savedVolumes.ambience)
        SetCVar("Sound_SFXVolume", savedVolumes.sfx)
        savedVolumes = nil
    end
end

local function startAssignedMountMusic()
    local activeMountID = nil

    local mountEntries = C_MountJournal.GetMountIDs()
    for _, mountID in ipairs(mountEntries) do
        local _, _, _, isActive = C_MountJournal.GetMountInfoByID(mountID)
        if isActive then
            activeMountID = mountID
            break
        end
    end

    if not activeMountID then return end

    local selectedSongFileId = SelectedMountMusicValues[activeMountID]
    if selectedSongFileId then
        if not savedVolumes then
            savedVolumes = {
                music = GetCVar("Sound_MusicVolume"),
                ambience = GetCVar("Sound_AmbienceVolume"),
                sfx = GetCVar("Sound_SFXVolume"),
            }
        end

        SetCVar("Sound_MusicVolume", 0.5)
        SetCVar("Sound_AmbienceVolume", 0.1)
        SetCVar("Sound_SFXVolume", 0.3)

        StopMusic()
        PlayMusic(selectedSongFileId)
    end
end


local function playMountMusic()
    if ns.GetSetting("enabled") == false then
        StopMusic()
        return
    end

    local isMounted = IsMounted()

    if isMounted and not alreadyMounted then
        alreadyMounted = true

        if mountTimer then
            mountTimer:Cancel()
            mountTimer = nil
        end

        local musicDelay = ns.GetSetting("mountDelay") or 0

        if musicDelay > 0 then
            mountTimer = C_Timer.NewTimer(musicDelay, function()
                if IsMounted() then
                    startAssignedMountMusic()
                end
                mountTimer = nil
            end)
        else
            startAssignedMountMusic()
        end
    elseif not isMounted and alreadyMounted then
        alreadyMounted = false
        if mountTimer then
            mountTimer:Cancel()
            mountTimer = nil
        end

        StopMusic()
        restoreAudioVolumes()
    end
end

local function onEvent(self, event, ...)
    if event == "ADDON_LOADED" then
        local loadedAddonName = ...
        if loadedAddonName ~= addonName then return end

        SelectedMountMusicValues = SelectedMountMusicValues or {}

        local version = C_AddOns.GetAddOnMetadata(addonName, "Version") or ""
        local prefix = "|cff00ccffMountMusic|r"
        local verText = version ~= "" and (" |cff888888v" .. version .. "|r") or ""
        print(prefix .. verText .. " loaded! Click the minimap icon for settings.")

        self:UnregisterEvent("ADDON_LOADED")
    elseif event == "PLAYER_MOUNT_DISPLAY_CHANGED" then
        playMountMusic()
    end
end

ns.mountMusicSettingsFrame:RegisterEvent("ADDON_LOADED")
ns.mountMusicSettingsFrame:RegisterEvent("PLAYER_MOUNT_DISPLAY_CHANGED")
ns.mountMusicSettingsFrame:SetScript("OnEvent", onEvent)
