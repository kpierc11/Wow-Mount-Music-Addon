local searchAndFilterContainer = CreateFrame("Frame", nil, searchFilterMountBoxContainer, "HorizontalLayoutFrame")
searchAndFilterContainer.layoutIndex = 1

-- Configure padding and spacing via key-values
searchAndFilterContainer.spacing = 20      -- Space in pixels between child frames
searchAndFilterContainer.leftPadding = 20  -- Inner padding on the left
searchAndFilterContainer.rightPadding = 12 -- Inner padding on the right
searchAndFilterContainer.topPadding = 10   -- Inner padding on the top
searchAndFilterContainer.bottomPadding = 0 -- Inner padding on the bottom


local searchBox = CreateFrame("EditBox", nil, searchAndFilterContainer, "SearchBoxTemplate")
searchBox:SetAllPoints()
searchBox:SetAutoFocus(false)
searchBox:SetSize(150, 22)
searchBox:SetScale(1)
searchBox:SetFontObject("GameFontHighlightSmall")
searchBox.Instructions:SetText("Search mounts...")
searchBox.layoutIndex = 1
searchBox.align = "center"

local totalMounts = C_MountJournal.GetNumMounts()

local function SearchMountList(searchText)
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


local function FilterMountList(filterType)
    local filteredData = {}

    for _, mountData in ipairs(allMountData) do
        if not mountData then
            return
        end
        print(mountData.IsCollected)

        if filterType == "collected" and mountData.IsCollected then
            table.insert(filteredData, mountData)
        elseif filterType == "notCollected" and not mountData.IsCollected then
            table.insert(filteredData, mountData)
        elseif filterType == "" then
            table.insert(filteredData, mountData)
        end
    end

    if filteredData then
        local data = CreateDataProvider(filteredData)
        mountScrollBox:SetDataProvider(data)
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
    SearchMountList(searchText)
end)

searchBox.clearButton:HookScript("OnClick", function(self)
    local searchText = self:GetText()

    SearchMountList("")
end)



local filterState = {
    collectedOnly = false,
    NotCollected = false,
}

local filterBtn = CreateFrame("DropdownButton", nil, searchAndFilterContainer, "WowStyle1FilterDropdownTemplate")
filterBtn:SetSize(95, 22)
filterBtn:SetAllPoints()
filterBtn:SetText("Filter")
filterBtn.align = "center"
filterBtn.layoutIndex = 2

-- Setup the dropdown menu options
filterBtn:SetupMenu(function(dropdown, rootDescription)
    rootDescription:CreateCheckbox("Collected Only", function()
        return filterState.collectedOnly
    end, function()
        filterState.collectedOnly = not filterState.collectedOnly
        if filterState.collectedOnly then
            FilterMountList("collected")
            print(totalMounts)
        else
            FilterMountList("")
        end
    end)

    rootDescription:CreateCheckbox("Not Collected", function()
        return filterState.NotCollected
    end, function()
        filterState.NotCollected = not filterState.NotCollected
        if filterState.NotCollected then
            FilterMountList("notCollected")
            print(totalMounts)
        else
            FilterMountList("")
        end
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


searchAndFilterContainer:Layout()
