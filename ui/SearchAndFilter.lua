local searchBox = CreateFrame("EditBox", nil, mountMusicSettingsFrame, "SearchBoxTemplate")
searchBox:SetPoint("TOPLEFT", mountMusicSettingsFrame, 30, -30)
searchBox:SetAutoFocus(false)
searchBox:SetSize(200, 24)
searchBox:SetScale(1.25)
searchBox:SetFontObject("GameFontHighlightSmall")
searchBox.Instructions:SetText("Search mounts...")

local function FilterMountList(searchText)
    local filteredData = {}

    for _, mountData in ipairs(allMountData) do
        if not mountData then
            return
        end

        local initPos = 1           -- controls the position from which we begin the string comparison. 1 is the first character
        local noPatternMatch = true -- disables lua pattern matching on the string.find call
        local foundMatch = string.find(string.lower(mountData.MountName), string.lower(searchText), initPos,
            noPatternMatch)

        local isDuplicate = false
        if tContains(filteredData, mountData.MountName) then
            isDuplicate = true
        end

        if foundMatch and not isDuplicate then
            table.insert(filteredData, mountData)
        end
    end

    if filteredData then
        local dataProvider = CreateDataProvider(filteredData)
        mountScrollBox:SetDataProvider(dataProvider)
    end
end

searchBox:SetScript("OnTextChanged", function(self)
    local searchText = self:GetText()
    if searchText == "" then
        searchBox.Instructions:SetText("Search mounts...")
        return
    else
        searchBox.Instructions:SetText("")
    end

    -- Call your function to filter the DataProvider based on searchText
    FilterMountList(searchText)
end)

searchBox.clearButton:HookScript("OnClick", function(self)
    local searchText = self:GetText()

    FilterMountList("")
end)



local filterState = {
    collectedOnly = false,
    favoritesOnly = false,
}

local filterBtn = CreateFrame("DropdownButton", nil, mountMusicSettingsFrame, "WowStyle1FilterDropdownTemplate")
filterBtn:SetSize(95, 22)
filterBtn:SetPoint("TOPRIGHT", mountMusicSettingsFrame, "TOPRIGHT", -30, -30)
filterBtn:SetText("Filter")

-- Setup the dropdown menu options
filterBtn:SetupMenu(function(dropdown, rootDescription)
    rootDescription:CreateCheckbox("Collected Only", function()
        return filterState.collectedOnly
    end, function()
        filterState.collectedOnly = not filterState.collectedOnly
        -- RefreshMountList() -- Call your function that rebuilds the DataProvider
    end)

    rootDescription:CreateCheckbox("Favorites Only", function()
        return filterState.favoritesOnly
    end, function()
        filterState.favoritesOnly = not filterState.favoritesOnly
        -- RefreshMountList()
    end)
end)


local section = CreateFrame("Frame", nil, mountMusicSettingsFrame)
section:SetSize(300, 28)
section.isExpanded = false

local header = CreateFrame("Button", nil, section, "BackdropTemplate")
header:SetPoint("RIGHT", 0, 0)
header:SetPoint("RIGHT", 0, 0)
header:SetHeight(28)

header.label = header:CreateFontString(nil, "OVERLAY", "GameFontNormal")
header.label:SetPoint("LEFT", 8, 0)
header.label:SetText(titleText)

header.chevron = header:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
header.chevron:SetPoint("RIGHT", -8, 0)
header.chevron:SetText("+")

local body = CreateFrame("Frame", nil, section)
body:SetPoint("TOPLEFT", header, "BOTTOMLEFT", 0, -2)
body:SetPoint("TOPRIGHT", header, "BOTTOMRIGHT", 0, -2)
body:SetHeight(bodyHeight or 80)
body:Hide()

function section:SetExpanded(expanded)
    self.isExpanded = not not expanded
    body:SetShown(self.isExpanded)
    header.chevron:SetText(self.isExpanded and "-" or "+")
    if self.isExpanded then
        self:SetHeight(header:GetHeight() + body:GetHeight() + 2)
    else
        self:SetHeight(header:GetHeight())
    end
    if parent.LayoutSections then
        parent:LayoutSections()
    end
end

header:SetScript("OnClick", function()
    section:SetExpanded(not section.isExpanded)
end)

section.header = header
section.body = body
