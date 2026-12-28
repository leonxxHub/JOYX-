-- JULIAN CHAT | Gold Minimal UI
-- LocalScript for StarterPlayer > StarterPlayerScripts in an experience you own.
-- This is a local interface prototype: messages are not sent to other players.

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local old = playerGui:FindFirstChild("JulianChatUI")
if old then old:Destroy() end

local GOLD = Color3.fromRGB(235, 190, 83)
local GOLD_DARK = Color3.fromRGB(95, 68, 25)
local BLACK = Color3.fromRGB(9, 9, 11)
local PANEL = Color3.fromRGB(18, 18, 21)
local PANEL_2 = Color3.fromRGB(29, 29, 32)
local WHITE = Color3.fromRGB(245, 245, 245)
local MUTED = Color3.fromRGB(160, 160, 165)
local GREEN = Color3.fromRGB(55, 205, 110)

local gui = Instance.new("ScreenGui")
gui.Name = "JulianChatUI"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.Parent = playerGui

local function corner(parent, radius)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, radius or 10)
    c.Parent = parent
    return c
end

local function outline(parent, color, thickness, transparency)
    local s = Instance.new("UIStroke")
    s.Color = color or GOLD
    s.Thickness = thickness or 1
    s.Transparency = transparency or 0.2
    s.Parent = parent
    return s
end

local function label(parent, text, size, color, font, xAlign)
    local l = Instance.new("TextLabel")
    l.BackgroundTransparency = 1
    l.Text = text
    l.TextColor3 = color or WHITE
    l.Font = font or Enum.Font.Gotham
    l.TextSize = size or 14
    l.TextXAlignment = xAlign or Enum.TextXAlignment.Left
    l.TextYAlignment = Enum.TextYAlignment.Center
    l.Parent = parent
    return l
end

local function button(parent, text, size, bg, fg)
    local b = Instance.new("TextButton")
    b.Size = size
    b.BackgroundColor3 = bg or PANEL_2
    b.BorderSizePixel = 0
    b.Text = text
    b.TextColor3 = fg or WHITE
    b.Font = Enum.Font.GothamSemibold
    b.TextSize = 13
    b.AutoButtonColor = true
    b.Parent = parent
    corner(b, 9)
    return b
end

local main = Instance.new("Frame")
main.Name = "Main"
main.AnchorPoint = Vector2.new(0.5, 0.5)
main.Position = UDim2.fromScale(0.5, 0.5)
main.Size = UDim2.new(0.96, 0, 0.92, 0)
main.BackgroundColor3 = BLACK
main.BorderSizePixel = 0
main.Parent = gui
corner(main, 18)
outline(main, GOLD, 2, 0.08)

local sizeConstraint = Instance.new("UISizeConstraint")
sizeConstraint.MinSize = Vector2.new(320, 260)
sizeConstraint.MaxSize = Vector2.new(980, 680)
sizeConstraint.Parent = main

local header = Instance.new("Frame")
header.Name = "Header"
header.Position = UDim2.fromOffset(10, 10)
header.Size = UDim2.new(1, -20, 0, 58)
header.BackgroundColor3 = PANEL
header.BorderSizePixel = 0
header.Parent = main
corner(header, 13)
outline(header, GOLD_DARK, 1, 0.25)

local crown = label(header, "♛", 34, GOLD, Enum.Font.GothamBold)
crown.Position = UDim2.fromOffset(12, 0)
crown.Size = UDim2.fromOffset(42, 58)
crown.TextXAlignment = Enum.TextXAlignment.Center

local brand = label(header, "JULIAN CHAT", 23, GOLD, Enum.Font.GothamBlack)
brand.Position = UDim2.fromOffset(58, 4)
brand.Size = UDim2.new(0.42, -58, 0, 31)

local tagline = label(header, "CHAT  •  CONNECT  •  ENJOY", 9, MUTED, Enum.Font.GothamMedium)
tagline.Position = UDim2.fromOffset(60, 33)
tagline.Size = UDim2.new(0.42, -60, 0, 16)

local announcement = label(header, "رسالة من المطور جوليان  •  أهلاً بيكم بـ JULIAN CHAT", 12, WHITE, Enum.Font.GothamMedium, Enum.TextXAlignment.Right)
announcement.Position = UDim2.new(0.47, 0, 0, 0)
announcement.Size = UDim2.new(0.43, -42, 1, 0)

local close = button(header, "×", UDim2.fromOffset(34, 34), Color3.fromRGB(47, 34, 19), GOLD)
close.Position = UDim2.new(1, -44, 0.5, -17)
close.TextSize = 22

local content = Instance.new("Frame")
content.BackgroundTransparency = 1
content.Position = UDim2.fromOffset(10, 78)
content.Size = UDim2.new(1, -20, 1, -130)
content.Parent = main

local chatPanel = Instance.new("Frame")
chatPanel.Name = "ChatPanel"
chatPanel.Position = UDim2.new(0, 0, 0, 0)
chatPanel.Size = UDim2.new(0.72, -7, 1, 0)
chatPanel.BackgroundColor3 = PANEL
chatPanel.BorderSizePixel = 0
chatPanel.Parent = content
corner(chatPanel, 13)
outline(chatPanel, GOLD_DARK, 1, 0.45)

local tabs = Instance.new("Frame")
tabs.BackgroundTransparency = 1
tabs.Position = UDim2.fromOffset(9, 9)
tabs.Size = UDim2.new(1, -18, 0, 38)
tabs.Parent = chatPanel

local tabLayout = Instance.new("UIListLayout")
tabLayout.FillDirection = Enum.FillDirection.Horizontal
tabLayout.Padding = UDim.new(0, 6)
tabLayout.SortOrder = Enum.SortOrder.LayoutOrder
tabLayout.Parent = tabs

local tabGeneral = button(tabs, "●  عام", UDim2.new(0.33, -4, 1, 0), GOLD, BLACK)
local tabPrivate = button(tabs, "قفل  خاص", UDim2.new(0.33, -4, 1, 0))
local tabFav = button(tabs, "★  المفضلة", UDim2.new(0.34, -4, 1, 0))

local online = label(chatPanel, "● متصل", 12, GREEN, Enum.Font.GothamBold, Enum.TextXAlignment.Right)
online.Position = UDim2.new(1, -86, 0, 55)
online.Size = UDim2.fromOffset(74, 22)

local messages = Instance.new("ScrollingFrame")
messages.Name = "Messages"
messages.Position = UDim2.fromOffset(10, 53)
messages.Size = UDim2.new(1, -20, 1, -111)
messages.BackgroundColor3 = Color3.fromRGB(12, 12, 14)
messages.BackgroundTransparency = 0.18
messages.BorderSizePixel = 0
messages.ScrollBarThickness = 3
messages.ScrollBarImageColor3 = GOLD
messages.CanvasSize = UDim2.fromOffset(0, 0)
messages.Parent = chatPanel
corner(messages, 10)

local list = Instance.new("UIListLayout")
list.Padding = UDim.new(0, 8)
list.SortOrder = Enum.SortOrder.LayoutOrder
list.Parent = messages

local messageCount = 0
local messageData = {}
local favorites = {}

local function refreshCanvas()
    messages.CanvasSize = UDim2.fromOffset(0, list.AbsoluteContentSize.Y + 14)
    messages.CanvasPosition = Vector2.new(0, math.max(0, list.AbsoluteContentSize.Y))
end
list:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(refreshCanvas)

local function addMessage(name, body, isSystem)
    messageCount += 1
    table.insert(messageData, {name = name, body = body, system = isSystem == true})
    local item = Instance.new("Frame")
    item.Size = UDim2.new(1, -12, 0, 57)
    item.BackgroundColor3 = isSystem and Color3.fromRGB(39, 31, 17) or Color3.fromRGB(27, 27, 30)
    item.BorderSizePixel = 0
    item.LayoutOrder = messageCount
    item.Parent = messages
    corner(item, 9)

    local nameLabel = label(item, name, 13, isSystem and GOLD or GOLD, Enum.Font.GothamBold)
    nameLabel.Position = UDim2.fromOffset(12, 5)
    nameLabel.Size = UDim2.new(1, -24, 0, 19)

    local bodyLabel = label(item, body, 13, WHITE, Enum.Font.Gotham)
    bodyLabel.Position = UDim2.fromOffset(12, 26)
    bodyLabel.Size = UDim2.new(1, -24, 0, 23)
    bodyLabel.TextTruncate = Enum.TextTruncate.AtEnd
    refreshCanvas()
end

addMessage("haAaiderz  ♛", "مرحباً بيكم في JULIAN CHAT ✨")
addMessage("SYSTEM", "هاي واجهة تجريبية بتصميم Gold Minimal.", true)

local composer = Instance.new("Frame")
composer.BackgroundTransparency = 1
composer.Position = UDim2.new(0, 10, 1, -49)
composer.Size = UDim2.new(1, -20, 0, 39)
composer.Parent = chatPanel

local input = Instance.new("TextBox")
input.Size = UDim2.new(1, -88, 1, 0)
input.BackgroundColor3 = PANEL_2
input.BorderSizePixel = 0
input.PlaceholderText = "اكتب رسالتك هنا..."
input.PlaceholderColor3 = MUTED
input.Text = ""
input.TextColor3 = WHITE
input.Font = Enum.Font.Gotham
input.TextSize = 13
input.ClearTextOnFocus = false
input.Parent = composer
corner(input, 9)

local send = button(composer, "إرسال", UDim2.fromOffset(78, 39), GOLD, BLACK)
send.Position = UDim2.new(1, -78, 0, 0)

local side = Instance.new("Frame")
side.Name = "ProfileAndTools"
side.Position = UDim2.new(0.72, 7, 0, 0)
side.Size = UDim2.new(0.28, -7, 1, 0)
side.BackgroundColor3 = PANEL
side.BorderSizePixel = 0
side.Parent = content
corner(side, 13)
outline(side, GOLD_DARK, 1, 0.45)

local profile = Instance.new("Frame")
profile.Position = UDim2.fromOffset(8, 8)
profile.Size = UDim2.new(1, -16, 0, 78)
profile.BackgroundColor3 = Color3.fromRGB(25, 23, 20)
profile.BorderSizePixel = 0
profile.Parent = side
corner(profile, 11)

local avatar = label(profile, "♛", 28, GOLD, Enum.Font.GothamBold, Enum.TextXAlignment.Center)
avatar.Position = UDim2.fromOffset(7, 7)
avatar.Size = UDim2.fromOffset(54, 54)
outline(avatar, GOLD, 1, 0.25)

local playerName = label(profile, player.DisplayName, 14, WHITE, Enum.Font.GothamBold)
playerName.Position = UDim2.fromOffset(68, 15)
playerName.Size = UDim2.new(1, -76, 0, 23)
local role = label(profile, "لاعب • JULIAN CHAT", 10, MUTED, Enum.Font.Gotham)
role.Position = UDim2.fromOffset(68, 39)
role.Size = UDim2.new(1, -76, 0, 18)

local toolHolder = Instance.new("Frame")
toolHolder.BackgroundTransparency = 1
toolHolder.Position = UDim2.fromOffset(8, 96)
toolHolder.Size = UDim2.new(1, -16, 1, -104)
toolHolder.Parent = side

local toolList = Instance.new("UIListLayout")
toolList.Padding = UDim.new(0, 6)
toolList.SortOrder = Enum.SortOrder.LayoutOrder
toolList.Parent = toolHolder

local function toolButton(text, callback)
    local b = button(toolHolder, text, UDim2.new(1, 0, 0, 37), PANEL_2, WHITE)
    b.TextSize = 12
    b.MouseButton1Click:Connect(callback)
    return b
end

local function popup(titleText, bodyText)
    local shade = Instance.new("Frame")
    shade.Size = UDim2.fromScale(1, 1)
    shade.BackgroundColor3 = BLACK
    shade.BackgroundTransparency = 0.2
    shade.ZIndex = 30
    shade.Parent = main

    local box = Instance.new("Frame")
    box.AnchorPoint = Vector2.new(0.5, 0.5)
    box.Position = UDim2.fromScale(0.5, 0.5)
    box.Size = UDim2.new(0.72, 0, 0, 150)
    box.BackgroundColor3 = PANEL
    box.BorderSizePixel = 0
    box.ZIndex = 31
    box.Parent = shade
    corner(box, 13)
    outline(box, GOLD, 1.5, 0.1)

    local title = label(box, titleText, 16, GOLD, Enum.Font.GothamBold)
    title.Position = UDim2.fromOffset(14, 10)
    title.Size = UDim2.new(1, -28, 0, 25)
    title.ZIndex = 32

    local body = label(box, bodyText, 12, WHITE, Enum.Font.Gotham)
    body.Position = UDim2.fromOffset(14, 40)
    body.Size = UDim2.new(1, -28, 0, 65)
    body.TextWrapped = true
    body.TextYAlignment = Enum.TextYAlignment.Top
    body.ZIndex = 32

    local done = button(box, "إغلاق", UDim2.fromOffset(76, 28), GOLD, BLACK)
    done.Position = UDim2.new(1, -90, 1, -38)
    done.ZIndex = 32
    done.MouseButton1Click:Connect(function() shade:Destroy() end)
end

toolButton("♟  اللاعبون الموجودون", function()
    local names = {}
    for _, plr in ipairs(Players:GetPlayers()) do
        table.insert(names, plr.DisplayName .. "  (@" .. plr.Name .. ")")
    end
    popup("اللاعبون الموجودون", #names > 0 and table.concat(names, "\n") or "ماكو لاعبين حالياً.")
end)

toolButton("⌕  البحث بالرسائل", function()
    local query = input.Text:lower()
    if query == "" then
        popup("البحث", "اكتب كلمة البحث بمربع الرسالة أولاً.")
        return
    end
    local hits = {}
    for _, item in ipairs(messageData) do
        if item.name:lower():find(query, 1, true) or item.body:lower():find(query, 1, true) then
            table.insert(hits, item.name .. ": " .. item.body)
        end
    end
    popup("نتائج البحث", #hits > 0 and table.concat(hits, "\n") or "ما لكيت نتيجة مطابقة.")
end)

toolButton("★  إضافة آخر رسالة للمفضلة", function()
    local last = messageData[#messageData]
    if last then
        table.insert(favorites, last.name .. ": " .. last.body)
        popup("المفضلة", "انضافت آخر رسالة للمفضلة.")
    else
        popup("المفضلة", "ماكو رسائل حالياً.")
    end
end)

toolButton("؟  المساعدة", function()
    popup("مساعدة JULIAN CHAT", "هاي نسخة واجهة تجريبية. الرسائل محلية على جهازك فقط، وماكو اتصال بخادم أو صلاحيات إدارة فعلية.")
end)

toolButton("✦  عرض المفضلة", function()
    popup("الرسائل المفضلة", #favorites > 0 and table.concat(favorites, "\n") or "بعد ما ضفت رسائل للمفضلة.")
end)

local function setTab(active, inactive1, inactive2)
    active.BackgroundColor3 = GOLD
    active.TextColor3 = BLACK
    for _, b in ipairs({inactive1, inactive2}) do
        b.BackgroundColor3 = PANEL_2
        b.TextColor3 = WHITE
    end
end

tabGeneral.MouseButton1Click:Connect(function()
    setTab(tabGeneral, tabPrivate, tabFav)
    popup("الدردشة العامة", "الرسائل المعروضة هنا تجريبية ومحلية.")
end)
tabPrivate.MouseButton1Click:Connect(function()
    setTab(tabPrivate, tabGeneral, tabFav)
    popup("الخاص", "واجهة الرسائل الخاصة تحتاج ربطاً آمناً داخل لعبتك.")
end)
tabFav.MouseButton1Click:Connect(function()
    setTab(tabFav, tabGeneral, tabPrivate)
    popup("المفضلة", #favorites > 0 and table.concat(favorites, "\n") or "بعد ما ضفت رسائل للمفضلة.")
end)

local footer = Instance.new("Frame")
footer.BackgroundColor3 = PANEL
footer.Position = UDim2.new(0, 10, 1, -43)
footer.Size = UDim2.new(1, -20, 0, 33)
footer.BorderSizePixel = 0
footer.Parent = main
corner(footer, 10)
outline(footer, GOLD_DARK, 1, 0.4)

local footerText = label(footer, "♛   JULIAN CHAT  •  Gold Edition", 11, GOLD, Enum.Font.GothamBold, Enum.TextXAlignment.Center)
footerText.Size = UDim2.new(1, -150, 1, 0)
footerText.Position = UDim2.fromOffset(75, 0)

local sizeButtons = Instance.new("Frame")
sizeButtons.BackgroundTransparency = 1
sizeButtons.Position = UDim2.fromOffset(6, 3)
sizeButtons.Size = UDim2.fromOffset(135, 27)
sizeButtons.Parent = footer
local sizeLayout = Instance.new("UIListLayout")
sizeLayout.FillDirection = Enum.FillDirection.Horizontal
sizeLayout.Padding = UDim.new(0, 4)
sizeLayout.Parent = sizeButtons

local function sizeButton(txt, width, scaleX, scaleY)
    local b = button(sizeButtons, txt, UDim2.fromOffset(width, 26), PANEL_2, WHITE)
    b.TextSize = 10
    b.MouseButton1Click:Connect(function()
        main.Size = UDim2.new(scaleX, 0, scaleY, 0)
    end)
end
sizeButton("S", 34, 0.78, 0.78)
sizeButton("M", 34, 0.88, 0.88)
sizeButton("L", 34, 0.96, 0.92)

send.MouseButton1Click:Connect(function()
    local text = input.Text
    if text:match("%S") then
        addMessage(player.DisplayName, text, false)
        input.Text = ""
    end
end)
input.FocusLost:Connect(function(enterPressed)
    if enterPressed then send:Activate() end
end)

-- Drag the window from its header.
local dragging, dragStart, startPos
header.InputBegan:Connect(function(obj)
    if obj.UserInputType == Enum.UserInputType.MouseButton1 or obj.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = obj.Position
        startPos = main.Position
    end
end)
UserInputService.InputChanged:Connect(function(obj)
    if dragging and (obj.UserInputType == Enum.UserInputType.MouseMovement or obj.UserInputType == Enum.UserInputType.Touch) then
        local delta = obj.Position - dragStart
        main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)
UserInputService.InputEnded:Connect(function(obj)
    if obj.UserInputType == Enum.UserInputType.MouseButton1 or obj.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

local reopen = button(gui, "♛", UDim2.fromOffset(48, 48), BLACK, GOLD)
reopen.Name = "ReopenButton"
reopen.Position = UDim2.new(0, 14, 0.5, -24)
reopen.Visible = false
reopen.TextSize = 24
outline(reopen, GOLD, 1.5, 0.05)

close.MouseButton1Click:Connect(function()
    main.Visible = false
    reopen.Visible = true
end)
reopen.MouseButton1Click:Connect(function()
    main.Visible = true
    reopen.Visible = false
end)

main.BackgroundTransparency = 1
TweenService:Create(main, TweenInfo.new(0.35, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
    BackgroundTransparency = 0
}):Play()
