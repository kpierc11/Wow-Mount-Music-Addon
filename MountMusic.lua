local addonName, ns = ...

--Check for first time mounting up--
local alreadyMounted          = false

--Initial position of mount ui element in the options panel --
local mountUiYPos             = 230;

--Number of mounts --
local numMounts               = GetNumCompanions("MOUNT")

local druidFormDefinitions = {
    { name = "Bear Form", spellID = 5487, fallbackIcon = "Interface\\Icons\\Ability_Racial_BearForm" },
    { name = "Dire Bear Form", spellID = 9634, fallbackIcon = "Interface\\Icons\\Ability_Racial_BearForm" },
    { name = "Cat Form", spellID = 768, fallbackIcon = "Interface\\Icons\\Ability_Druid_CatForm" },
    { name = "Travel Form", spellID = 783, fallbackIcon = "Interface\\Icons\\Ability_Druid_TravelForm" },
    { name = "Aquatic Form", spellID = 1066, fallbackIcon = "Interface\\Icons\\Ability_Druid_AquaticForm" },
    { name = "Moonkin Form", spellID = 24858, fallbackIcon = "Interface\\Icons\\Spell_Nature_ForceOfNature" },
}

local druidFormNamesBySpellID = {}
for _, form in ipairs(druidFormDefinitions) do
    druidFormNamesBySpellID[form.spellID] = form.name
end


local function getDruidFormIcon(form)
    if C_Spell and C_Spell.GetSpellTexture then
        return C_Spell.GetSpellTexture(form.spellID) or form.fallbackIcon
    end
    if GetSpellTexture then
        return GetSpellTexture(form.spellID) or form.fallbackIcon
    end
    if GetSpellInfo then
        local _, _, icon = GetSpellInfo(form.spellID)
        return icon or form.fallbackIcon
    end
    return form.fallbackIcon
end

local function createDruidFormUiElements(yPos)
    local _, classToken = UnitClass("player")
    if classToken ~= "DRUID" then
        return yPos
    end

    local heading = CreateFrame("Frame", nil, scrollChild)
    table.insert(settingsContentFrames, heading)
    heading:SetSize(400, 40)
    heading:SetPoint("TOP", 0, -yPos)
    heading.text = heading:CreateFontString(nil, "ARTWORK", "GameFontNormalLarge")
    heading.text:SetPoint("CENTER")
    heading.text:SetText("Druid Forms")

    yPos = yPos + 50
    for formIndex, form in ipairs(druidFormDefinitions) do
        createMountUiElements("form" .. formIndex, yPos, form.name, getDruidFormIcon(form))
        yPos = yPos + 90
    end

    return yPos + 20
end



-- Play music when mounted --
local currentlyPlayingDruidFormMusic = false
local currentlyPlayingDruidFormKey
local currentlyPlayingDruidSongFileId
local formMusicFadePending = false
local formMusicFadeToken = 0

local function cancelFormMusicFade()
    formMusicFadeToken = formMusicFadeToken + 1
    formMusicFadePending = false
end

local function clearDruidFormMusicState()
    currentlyPlayingDruidFormMusic = false
    currentlyPlayingDruidFormKey = nil
    currentlyPlayingDruidSongFileId = nil
end

local function playMountMusic()
    if IsMounted() and alreadyMounted == false then
        cancelFormMusicFade()
        if currentlyPlayingDruidFormMusic then
            StopMusic()
            clearDruidFormMusicState()
        end
        local function startAssignedMountMusic(creatureID)
            if selectedMountMusicValues[creatureID] then
                SetCVar("Sound_MusicVolume", 0.5)
                SetCVar("Sound_AmbienceVolume", 0.1)
                SetCVar("Sound_SFXVolume", 0.3)
                local songName, selectedSongFileId = next(selectedMountMusicValues[creatureID])
                if songName == "secret song" then
                    StopMusic()
                    PlayMusic("Interface/AddOns/MountMusic/audio-files/secret-song.mp3")
                    alreadyMounted = true
                elseif selectedSongFileId then
                    StopMusic()
                    PlayMusic(selectedSongFileId)
                    alreadyMounted = true
                end
            end
        end

        if C_MountJournal and C_MountJournal.GetMountInfoByID then
            local mountEntries = C_MountJournal.GetMountIDs()
            for _, mountData in ipairs(mountEntries) do
                local _, creatureID, _, isActive = C_MountJournal.GetMountInfoByID(mountData)
                if isActive then
                    startAssignedMountMusic(creatureID)
                    break
                end
            end
        else
            for i = 1, numMounts do
                local _, creatureID, _, isSummoned = C_MountJournal.GetDisplayedMountInfo(i)
                if isSummoned then
                    startAssignedMountMusic(creatureID)
                end
            end
        end
    elseif IsMounted() == false and alreadyMounted then
        if not currentlyPlayingDruidFormMusic then
            StopMusic()
        end
        alreadyMounted = false
    end
end


--Handle events
local function onEvent(self, event, ...)
    if event == "ADDON_LOADED" then
        local addonName = ...
        if addonName == "MountMusic" then
            print("MountMusic version 1.0.0 loaded. Enjoy!")
            print("Please go into the mount music options settings and generate mount data.")
            print("If you don't have any mounts this addon will not work.")
            if selectedMountMusicValues == nil then
                _G.selectedMountMusicValues = {}
            end
            if selectedDruidFormMusicValues == nil then
                _G.selectedDruidFormMusicValues = {}
            end
        end
    end
    if event == "UNIT_AURA" then
        local unitID = ...
        if (unitID == "player") then
            playMountMusic()
            -- playDruidFormMusic()
        end
    end
    if event == "UPDATE_SHAPESHIFT_FORM" or event == "PLAYER_ENTERING_WORLD" then
        -- playDruidFormMusic()
    end
end

--Register events and scripts --
ns.mountMusicSettingsFrame:RegisterEvent("ADDON_LOADED")
ns.mountMusicSettingsFrame:RegisterEvent("PLAYER_ENTERING_WORLD")
ns.mountMusicSettingsFrame:RegisterEvent("UPDATE_SHAPESHIFT_FORM")
ns.mountMusicSettingsFrame:RegisterUnitEvent("UNIT_AURA", "player")
ns.mountMusicSettingsFrame:SetScript("OnEvent", onEvent)
