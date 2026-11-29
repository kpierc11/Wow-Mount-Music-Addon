mountMusicSettingsFrame = CreateFrame("Frame", nil, UIParent, "SettingsFrameTemplate")
local mmFrameWidth            = 800
local mmFrameHeight           = 600

--Set Title of the Mount Music setting frame
local title                   = mountMusicSettingsFrame:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
title:SetPoint("TOP", 0, -4) -- a little padding from the very top
title:SetJustifyH("CENTER")
title:SetText("Mount Music Settings")
local file, _, flags = title:GetFont()
title:SetFont(file, 14, flags)


mountMusicSettingsFrame:SetPoint("CENTER")
mountMusicSettingsFrame:SetSize(mmFrameWidth, mmFrameHeight)

-- Make frame movable
mountMusicSettingsFrame:SetMovable(true)
mountMusicSettingsFrame:EnableMouse(true)
mountMusicSettingsFrame:RegisterForDrag("LeftButton")
mountMusicSettingsFrame:SetScript("OnDragStart", mountMusicSettingsFrame.StartMoving)
mountMusicSettingsFrame:SetScript("OnDragStop", mountMusicSettingsFrame.StopMovingOrSizing)

-- Make frame resizable
mountMusicSettingsFrame:SetResizable(true)

-- -- Resize handle (bottom-right corner)
-- local resizeButton = CreateFrame("Button", nil, mountMusicSettingsFrame)
-- resizeButton:SetSize(16, 16)
-- resizeButton:SetPoint("BOTTOMRIGHT", -4, 4)
-- resizeButton:SetNormalTexture("Interface\\ChatFrame\\UI-ChatIM-SizeGrabber-Up")
-- resizeButton:SetHighlightTexture("Interface\\ChatFrame\\UI-ChatIM-SizeGrabber-Highlight")
-- resizeButton:SetPushedTexture("Interface\\ChatFrame\\UI-ChatIM-SizeGrabber-Down")

-- resizeButton:SetScript("OnMouseDown", function()
--     mountMusicSettingsFrame:StartSizing("BOTTOMRIGHT")
-- end)
-- resizeButton:SetScript("OnMouseUp", function()
--     mountMusicSettingsFrame:StopMovingOrSizing()
-- end)