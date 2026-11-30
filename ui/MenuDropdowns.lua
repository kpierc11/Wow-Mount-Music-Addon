--Top Dropdown Menu Links --
local MountMusicTopLevelMenu = {
    { text = "No Music",         value = "noMusic",           isDirect = true },
    { text = "City Music",       menuList = "cityMusic" },
    { text = "Expansion Themes", menuList = "expansionThemes" },
    { text = "Musical Moments",  menuList = "musicMoments" },
    { text = "Zone Music",       menuList = "zoneMusic" },
    { text = "Raids",            menuList = "raids" },
}



local MountMusicCityMenu = {
    { text = "Stormwind",           menuList = "stormwind", },
    { text = "Orgrimmar",           menuList = "orgrimmar" },
    { text = "Darnassus (Legacy)",  menuList = "darnassus" },
    { text = "Undercity (Legacy)",  menuList = "undercity" },
    { text = "The Exodar",          menuList = "exodar" },
    { text = "Silvermoon City",     menuList = "silvermoon" },
    { text = "Dalaran (Northrend)", menuList = "dalaran" },
    { text = "Bastion",             menuList = "bastion" },
    { text = "Valdrakken",          menuList = "valdrakken" },
}


-- --Create Mount Music ui components for the options panel
-- local function createMountUiElements(id, yPos, formName, formIcon, mountData)
--     local width = 45
--     local height = 45
--     local x = 10
--     local creatureName, creatureID, icon, active, isUsable, sourceType, isFavorite, isFactionSpecific, faction, hideOnChar, isCollected =
--         C_MountJournal.GetDisplayedMountInfo(id)

--     local frame = CreateFrame("Frame", "mountMusicUiElement" .. id, scrollChild,
--         "ToolTipBorderedFrameTemplate")
--     frame:SetPoint("CENTER", x, yPos)
--     frame:SetWidth(600 - 80)
--     frame:SetHeight(70)

--     local mountIconButton = CreateFrame("Button", nil, frame)

--     mountIconButton:SetSize(width, height)
--     mountIconButton:SetPoint("LEFT", 20, 0)
--     if not formName then
--         if not mountData or mountData.isCollected then
--             mountIconButton:SetScript("OnClick", function()
--                 CastSpellByName(creatureName)
--             end)
--         else
--             mountIconButton:SetScript("OnEnter", function(self)
--                 GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
--                 GameTooltip:AddLine("Mount not acquired yet", 1, 0.82, 0)
--                 GameTooltip:Show()
--             end)
--             mountIconButton:SetScript("OnLeave", GameTooltip_Hide)
--         end
--     end

--     mountIconButton.Texture = frame:CreateTexture("mount music top icon",
--         "ARTWORK")
--     mountIconButton.Texture:SetWidth(width)
--     mountIconButton.Texture:SetHeight(height)
--     mountIconButton.Texture:SetPoint("LEFT", 20, 0)
--     mountIconButton.Texture:SetTexture(icon)
--     if mountData and not mountData.isCollected then
--         mountIconButton.Texture:SetDesaturated(true)
--         mountIconButton.Texture:SetVertexColor(0.45, 0.45, 0.45)
--     end

--     frame.Text = frame:CreateFontString(nil, "OVERLAY", "GameTooltipText")
--     frame.Text:SetPoint("LEFT", 75, 0)
--     frame.Text:SetWidth(200)
--     frame.Text:SetWordWrap(true)
--     frame.Text:SetJustifyH("LEFT")
--     frame.Text:SetText(creatureName)
--     if mountData and not mountData.isCollected then
--         frame.Text:SetTextColor(0.55, 0.55, 0.55)
--     end


--     local dropDown = CreateFrame("Frame", "mountMusicUiDropdown" .. nextUiRowId, frame,
--         "UIDropDownMenuTemplate")
--     dropDown:SetPoint("RIGHT", 0, 0)
--     dropDown:SetWidth(200)
--     UIDropDownMenu_SetWidth(dropDown, 200)

--     -- Set visible label font
--     local textRegion = _G["mountMusicUiDropdown" .. nextUiRowId .. "Text"]
--     if textRegion then
--         textRegion:SetFont("Fonts\\FRIZQT__.TTF", 14)
--     end

--     if musicValues and musicValues[creatureID] then
--         local selectedSongName, selectedSongFileId = next(musicValues[creatureID])
--         UIDropDownMenu_SetText(dropDown, selectedSongName)
--     else
--         UIDropDownMenu_SetText(dropDown, "Select a song")
--     end
--     if mountData and not mountData.isCollected then
--         UIDropDownMenu_DisableDropDown(dropDown)
--     end


--     local function handleDropdownSelect(self)
--         local selectedText = self:GetText() -- Get the selected text from the button
--         local selectedValue = self.value
--         UIDropDownMenu_SetSelectedValue(dropDown, selectedValue)
--         UIDropDownMenu_SetText(dropDown, selectedText)
--         musicValues[creatureID] = { [selectedText] = selectedValue }
--         if formName and druidFormSaveButton then
--             druidFormSaveButton:SetText("Save")
--         end
--     end


--     UIDropDownMenu_Initialize(dropDown, function(self, level, menuList)
--         local info = UIDropDownMenu_CreateInfo()
--         local selectedSongName, selectedSongFileId = {}

--         if musicValues[creatureID] then
--             selectedSongName, selectedSongFileId = next(musicValues[creatureID])
--         end

--         -- Top Level --
--         if level == 1 then
--             info.text = "No Music"
--             info.value = "noMusic"
--             info.checked = selectedSongName == "noMusic"
--             info.fontObject = GameFontNormal
--             info.func = handleDropdownSelect
--             UIDropDownMenu_AddButton(info, level)
--             info.text, info.hasArrow, info.menuList = "City Music", true, "cityMusic"
--             info.fontObject = GameFontNormal
--             info.checked = false
--             UIDropDownMenu_AddButton(info)
--             info.text, info.hasArrow, info.menuList = "Expansion Themes", true, "expansionThemes"
--             info.fontObject = GameFontNormal
--             info.checked = false
--             UIDropDownMenu_AddButton(info)
--             info.text, info.hasArrow, info.menuList = "Musical Moments", true, "musicMoments"
--             info.fontObject = GameFontNormal
--             info.checked = false
--             UIDropDownMenu_AddButton(info)
--             info.text, info.hasArrow, info.menuList = "Zone Music", true, "zoneMusic"
--             info.fontObject = GameFontNormal
--             info.checked = false
--             UIDropDownMenu_AddButton(info)
--             info.text, info.hasArrow, info.menuList = "Raids", true, "raids"
--             info.fontObject = GameFontNormal
--             info.checked = false
--             UIDropDownMenu_AddButton(info)
--         end

--         --Second Level --
--         if menuList == "cityMusic" then
--             info.text, info.hasArrow, info.menuList = "Stormwind", true, "stormwind"
--             info.fontObject = GameFontNormal
--             UIDropDownMenu_AddButton(info, level)
--             info.text, info.hasArrow, info.menuList = "Orgrimmar", true, "orgrimmar"
--             info.fontObject = GameFontNormal
--             UIDropDownMenu_AddButton(info, level)
--             info.text, info.hasArrow, info.menuList = "Thunderbluff", true, "thunderbluff"
--             info.fontObject = GameFontNormal
--             UIDropDownMenu_AddButton(info, level)
--             info.text, info.hasArrow, info.menuList = "Darnassus", true, "darnassus"
--             info.fontObject = GameFontNormal
--             UIDropDownMenu_AddButton(info, level)
--             info.text, info.hasArrow, info.menuList = "Ironforge", true, "ironforge"
--             info.fontObject = GameFontNormal
--             UIDropDownMenu_AddButton(info, level)
--             info.text, info.hasArrow, info.menuList = "Silvermoon", true, "silvermoon"
--             info.fontObject = GameFontNormal
--             UIDropDownMenu_AddButton(info, level)
--             info.text, info.hasArrow, info.menuList = "Gnomeragan", true, "gnomeregan"
--             info.fontObject = GameFontNormal
--             UIDropDownMenu_AddButton(info, level)
--         elseif menuList == "expansionThemes" then
--             for key, value in pairs(musicTableExpansionThemes) do
--                 info.text = tostring(key)
--                 info.fontObject = GameFontNormal
--                 info.value = value
--                 info.checked = selectedSongName == key
--                 info.func = handleDropdownSelect
--                 UIDropDownMenu_AddButton(info, level)
--             end
--         elseif menuList == "musicMoments" then
--             info.text, info.hasArrow, info.menuList = "Battle", true, "battle"
--             info.fontObject = GameFontNormal
--             UIDropDownMenu_AddButton(info, level)
--             info.text, info.hasArrow, info.menuList = "Magic", true, "magic"
--             info.fontObject = GameFontNormal
--             UIDropDownMenu_AddButton(info, level)
--             info.text, info.hasArrow, info.menuList = "Mystery", true, "mystery"
--             info.fontObject = GameFontNormal
--             UIDropDownMenu_AddButton(info, level)
--             info.text, info.hasArrow, info.menuList = "Misc", true, "misc"
--             info.fontObject = GameFontNormal
--             UIDropDownMenu_AddButton(info, level)
--         elseif menuList == "zoneMusic" then
--             info.text, info.hasArrow, info.menuList = "Vanilla", true, "vanilla"
--             info.fontObject = GameFontNormal
--             UIDropDownMenu_AddButton(info, level)
--             info.text, info.hasArrow, info.menuList = "Burning Crusade", true, "burningCrusade"
--             info.fontObject = GameFontNormal
--             UIDropDownMenu_AddButton(info, level)
--             info.text, info.hasArrow, info.menuList = "Lich King", true, "lichKing"
--             info.fontObject = GameFontNormal
--             UIDropDownMenu_AddButton(info, level)
--         elseif menuList == "raids" then
--             info.text, info.hasArrow, info.menuList = "Karazhan", true, "karazhan"
--             info.fontObject = GameFontNormal
--             UIDropDownMenu_AddButton(info, level)
--             info.text, info.hasArrow, info.menuList = "Naxxramas", true, "naxxramas"
--             info.fontObject = GameFontNormal
--             UIDropDownMenu_AddButton(info, level)
--             info.text, info.hasArrow, info.menuList = "Ahn Quiraj", true, "ahnQuiraj"
--             info.fontObject = GameFontNormal
--             UIDropDownMenu_AddButton(info, level)
--             info.text, info.hasArrow, info.menuList = "Tempest Keep", true, "tempestKeep"
--             info.fontObject = GameFontNormal
--             UIDropDownMenu_AddButton(info, level)
--             info.text, info.hasArrow, info.menuList = "Black Temple", true, "blackTemple"
--             info.fontObject = GameFontNormal
--             UIDropDownMenu_AddButton(info, level)
--             info.text, info.hasArrow, info.menuList = "Sunwell", true, "sunwell"
--             info.fontObject = GameFontNormal
--             UIDropDownMenu_AddButton(info, level)
--         end

--         --City Level --
--         if menuList == "stormwind" then
--             for key, value in pairs(musicTableStormwind) do
--                 info.text = tostring(key)
--                 info.fontObject = GameFontNormal
--                 info.value = value
--                 info.checked = selectedSongName == key
--                 info.func = handleDropdownSelect
--                 UIDropDownMenu_AddButton(info, level)
--             end
--         elseif menuList == "orgrimmar" then
--             for key, value in pairs(musicTableOrgrimmar) do
--                 info.text = tostring(key)
--                 info.fontObject = GameFontNormal
--                 info.value = value
--                 info.checked = selectedSongName == key
--                 info.func = handleDropdownSelect
--                 UIDropDownMenu_AddButton(info, level)
--             end
--         elseif menuList == "thunderbluff" then
--             for key, value in pairs(musicTableThunderbluff) do
--                 info.text = tostring(key)
--                 info.fontObject = GameFontNormal
--                 info.value = value
--                 info.checked = selectedSongName == key
--                 info.func = handleDropdownSelect
--                 UIDropDownMenu_AddButton(info, level)
--             end
--         elseif menuList == "undercity" then
--             for key, value in pairs(musicTableUndercity) do
--                 info.text = tostring(key)
--                 info.value = value
--                 info.checked = selectedSongName == key
--                 info.fontObject = GameFontNormal
--                 info.func = handleDropdownSelect
--                 UIDropDownMenu_AddButton(info, level)
--             end
--         elseif menuList == "darnassus" then
--             for key, value in pairs(musicTableDarnassus) do
--                 info.text = tostring(key)
--                 info.fontObject = GameFontNormal
--                 info.value = value
--                 info.checked = selectedSongName == key
--                 info.func = handleDropdownSelect
--                 UIDropDownMenu_AddButton(info, level)
--             end
--         elseif menuList == "ironforge" then
--             for key, value in pairs(musicTableIronforge) do
--                 info.text = tostring(key)
--                 info.fontObject = GameFontNormal
--                 info.value = value
--                 info.checked = selectedSongName == key
--                 info.func = handleDropdownSelect
--                 UIDropDownMenu_AddButton(info, level)
--             end
--         elseif menuList == "silvermoon" then
--             for key, value in pairs(musicTableSilvermoon) do
--                 info.text = tostring(key)
--                 info.fontObject = GameFontNormal
--                 info.value = value
--                 info.checked = selectedSongName == key
--                 info.func = handleDropdownSelect
--                 UIDropDownMenu_AddButton(info, level)
--             end
--         elseif menuList == "gnomeregan" then
--             for key, value in pairs(musicTableGnomeregan) do
--                 info.text = tostring(key)
--                 info.fontObject = GameFontNormal
--                 info.value = value
--                 info.checked = selectedSongName == key
--                 info.func = handleDropdownSelect
--                 UIDropDownMenu_AddButton(info, level)
--             end
--         end

--         --Magical Moments --
--         if menuList == "battle" then
--             for key, value in pairs(musicTableBattle) do
--                 info.text = tostring(key)
--                 info.fontObject = GameFontNormal
--                 info.value = value
--                 info.checked = selectedSongName == key
--                 info.func = handleDropdownSelect
--                 UIDropDownMenu_AddButton(info, level)
--             end
--         elseif menuList == "magic" then
--             for key, value in pairs(musicTableMagic) do
--                 info.text = tostring(key)
--                 info.fontObject = GameFontNormal
--                 info.value = value
--                 info.checked = selectedSongName == key
--                 info.func = handleDropdownSelect
--                 UIDropDownMenu_AddButton(info, level)
--             end
--         elseif menuList == "mystery" then
--             for key, value in pairs(musicTableMystery) do
--                 info.text = tostring(key)
--                 info.fontObject = GameFontNormal
--                 info.value = value
--                 info.checked = selectedSongName == key
--                 info.func = handleDropdownSelect
--                 UIDropDownMenu_AddButton(info, level)
--             end
--         elseif menuList == "misc" then
--             for key, value in pairs(musicTableMisc) do
--                 info.text = tostring(key)
--                 info.fontObject = GameFontNormal
--                 info.value = value
--                 info.checked = selectedSongName == key
--                 info.func = handleDropdownSelect
--                 UIDropDownMenu_AddButton(info, level)
--             end
--         end



--         --Zone Music --
--         if menuList == "vanilla" then
--             for key, value in pairs(musicTableZoneVanilla) do
--                 info.text = tostring(key)
--                 info.fontObject = GameFontNormal
--                 info.value = value
--                 info.checked = selectedSongName == key
--                 info.func = handleDropdownSelect
--                 UIDropDownMenu_AddButton(info, level)
--             end
--         elseif menuList == "burningCrusade" then
--             for key, value in pairs(musicTableZoneTbc) do
--                 info.text = tostring(key)
--                 info.fontObject = GameFontNormal
--                 info.value = value
--                 info.checked = selectedSongName == key
--                 info.func = handleDropdownSelect
--                 UIDropDownMenu_AddButton(info, level)
--             end
--         elseif menuList == "lichKing" then
--             for key, value in pairs(musicTableZoneWrath) do
--                 info.text = tostring(key)
--                 info.fontObject = GameFontNormal
--                 info.value = value
--                 info.checked = selectedSongName == key
--                 info.func = handleDropdownSelect
--                 UIDropDownMenu_AddButton(info, level)
--             end
--         end


--         --Raids --
--         if menuList == "karazhan" then
--             for key, value in pairs(musicTableKarazhan) do
--                 info.text = tostring(key)
--                 info.fontObject = GameFontNormal
--                 info.value = value
--                 info.checked = selectedSongName == key
--                 info.func = handleDropdownSelect
--                 UIDropDownMenu_AddButton(info, level)
--             end
--         elseif menuList == "naxxramas" then
--             for key, value in pairs(musicTableNaxxramas) do
--                 info.text = tostring(key)
--                 info.fontObject = GameFontNormal
--                 info.value = value
--                 info.checked = selectedSongName == key
--                 info.func = handleDropdownSelect
--                 UIDropDownMenu_AddButton(info, level)
--             end
--         elseif menuList == "ahnQuiraj" then
--             for key, value in pairs(musicTableAhnQiraj) do
--                 info.text = tostring(key)
--                 info.fontObject = GameFontNormal
--                 info.value = value
--                 info.checked = selectedSongName == key
--                 info.func = handleDropdownSelect
--                 UIDropDownMenu_AddButton(info, level)
--             end
--         elseif menuList == "tempestKeep" then
--             for key, value in pairs(musicTableTempestKeep) do
--                 info.text = tostring(key)
--                 info.fontObject = GameFontNormal
--                 info.value = value
--                 info.checked = selectedSongName == key
--                 info.func = handleDropdownSelect
--                 UIDropDownMenu_AddButton(info, level)
--             end
--         elseif menuList == "blackTemple" then
--             for key, value in pairs(musicTableBlackTemple) do
--                 info.text = tostring(key)
--                 info.fontObject = GameFontNormal
--                 info.value = value
--                 info.checked = selectedSongName == key
--                 info.func = handleDropdownSelect
--                 UIDropDownMenu_AddButton(info, level)
--             end
--         elseif menuList == "sunwell" then
--             for key, value in pairs(musicTableSunwell) do
--                 info.text = tostring(key)
--                 info.fontObject = GameFontNormal
--                 info.value = value
--                 info.checked = selectedSongName == key
--                 info.func = handleDropdownSelect
--                 UIDropDownMenu_AddButton(info, level)
--             end
--         end
--     end)

--     return frame
-- end