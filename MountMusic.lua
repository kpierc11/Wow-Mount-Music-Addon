local addonName, ns = ...

-- Check for first time mounting up --
local alreadyMounted = false

local function startAssignedMountMusic(creatureID)
    DevTools_Dump(SelectedMountMusicValues[creatureID])
    if SelectedMountMusicValues[creatureID] then
        SetCVar("Sound_MusicVolume", 0.5)
        SetCVar("Sound_AmbienceVolume", 0.1)
        SetCVar("Sound_SFXVolume", 0.3)
        local songName, selectedSongFileId = next(SelectedMountMusicValues[creatureID])

        if selectedSongFileId then
            StopMusic()
            PlayMusic(selectedSongFileId)
            alreadyMounted = true
        end
    end
end

-- Play music when mounted --
local function playMountMusic()

    if ns.GetSetting("enabled") == false then
        return
    end


    if IsMounted() and alreadyMounted == false then
        if C_MountJournal and C_MountJournal.GetMountInfoByID then
            local mountEntries = C_MountJournal.GetMountIDs()
            for _, mountData in ipairs(mountEntries) do
                local name, spellID, icon, isActive, isUsable, sourceType, isFavorite, isFactionSpecific, faction, shouldHideOnChar, isCollected, mountID, isSteadyFlight = C_MountJournal.GetMountInfoByID(mountData)
                if isActive then
                    startAssignedMountMusic(mountID)
                    break
                end
            end
        else
            local mountEntries = C_MountJournal.GetMountIDs()
            for _, mountData in ipairs(mountEntries) do
                local name, spellID, icon, isActive, isUsable, sourceType, isFavorite, isFactionSpecific, faction, shouldHideOnChar, isCollected, mountID, isSteadyFlight = C_MountJournal.GetMountInfoByID(mountData)
                if isActive then
                    startAssignedMountMusic(mountID)
                    break
                end
            end
        end
    elseif IsMounted() == false and alreadyMounted then
        StopMusic()
        alreadyMounted = false
    end
end

-- Handle events --
local function onEvent(self, event, ...)
    if event == "ADDON_LOADED" then
        local loadedAddonName = ...
        if loadedAddonName == "MountMusic" then
            print("MountMusic version 1.0.0 loaded. Enjoy!")
            print("Please go into the mount music options settings and generate mount data.")
            print("If you don't have any mounts this addon will not work.")
            if SelectedMountMusicValues == nil then
                _G.SelectedMountMusicValues = {}
            end
        end
    elseif event == "UNIT_AURA" then
        local unitID = ...
        if unitID == "player" then
            playMountMusic()
        end
    end
end

-- Register events and scripts --
ns.mountMusicSettingsFrame:RegisterEvent("ADDON_LOADED")
ns.mountMusicSettingsFrame:RegisterUnitEvent("UNIT_AURA", "player")
ns.mountMusicSettingsFrame:SetScript("OnEvent", onEvent)
