local _, ns = ...

ns.mountMusicSettingsFrame = CreateFrame("Frame", nil, UIParent, "SettingsFrameTemplate")
local mmFrameWidth            = 800
local mmFrameHeight           = 600

--Set Title of the Mount Music setting frame
local title                   = ns.mountMusicSettingsFrame:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
title:SetPoint("TOP", 0, -4) -- a little padding from the very top
title:SetJustifyH("CENTER")
title:SetText("Mount Music Settings")
local file, _, flags = title:GetFont()
title:SetFont(file, 14, flags)


ns.mountMusicSettingsFrame:SetPoint("CENTER")
ns.mountMusicSettingsFrame:SetSize(mmFrameWidth, mmFrameHeight)

-- Make frame movable
ns.mountMusicSettingsFrame:SetMovable(true)
ns.mountMusicSettingsFrame:EnableMouse(true)
ns.mountMusicSettingsFrame:RegisterForDrag("LeftButton")
ns.mountMusicSettingsFrame:SetScript("OnDragStart", ns.mountMusicSettingsFrame.StartMoving)
ns.mountMusicSettingsFrame:SetScript("OnDragStop", ns.mountMusicSettingsFrame.StopMovingOrSizing)

-- Make frame resizable
ns.mountMusicSettingsFrame:SetResizable(false)


-- Create the inset container (matches the inner border of the Collections window)
local inset = CreateFrame("Frame", nil, ns.mountMusicSettingsFrame, "InsetFrameTemplate")
inset:SetAllPoints()

-- Apply the Collections parchment background texture
local bg = inset:CreateTexture(nil, "BACKGROUND")
bg:SetPoint("TOPLEFT", 3, -3)
bg:SetPoint("BOTTOMRIGHT", -3, 3)
bg:SetTexture("Interface\\Collections\\CollectionsBackgroundTile", true, true)
bg:SetHorizTile(true)
bg:SetVertTile(true)