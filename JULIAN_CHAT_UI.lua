-- JULIAN CHAT | Standalone UI prototype
-- Place this LocalScript in StarterPlayer > StarterPlayerScripts
-- Designed for an experience you own. No executor APIs, remote chat, or external requests.

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local old = playerGui:FindFirstChild("JulianChatUI")
if old then old:Destroy() end

local GOLD = Color3.fromRGB(222, 178, 76)
local BLACK = Color3.fromRGB(12, 12, 14)
local PANEL = Color3.fromRGB(21, 21, 24)
local MUTED = Color3.fromRGB(160, 160, 165)
local WHITE = Color3.fromRGB(245, 245, 245)

local gui = Instance.new("ScreenGui")
gui.Name = "JulianChatUI"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = false
gui.Parent = playerGui

local main = Instance.new("Frame")
main.Name = "Main"
main.Size = UDim2.fromOffset(390, 285)
main.Position = UDim2.new(0, 24, 0.5, -142)
main.BackgroundColor3 = BLACK
main.BorderSizePixel = 0
main.Parent = gui
Instance.new("UICorner", main).CornerRadius = UDim.new(0, 12)
local stroke = Instance.new("UIStroke", main)
stroke.Color = GOLD
stroke.Thickness = 1.3
stroke.Transparency = 0.18

local function label(parent, text, size, pos, dimensions, color, font)
    local obj = Instance.new("TextLabel")
    obj.BackgroundTransparency = 1
    obj.Text = text
    obj.TextColor3 = color or WHITE
    obj.Font = font or Enum.Font.Gotham
    obj.TextSize = size
    obj.Position = pos
    obj.Size = dimensions
    obj.TextXAlignment = Enum.TextXAlignment.Left
    obj.Parent = parent
    return obj
end

local header = Instance.new("Frame")
header.Name = "Header"
header.Size = UDim2.new(1, 0, 0, 46)
header.BackgroundColor3 = PANEL
header.BorderSizePixel = 0
header.Parent = main
Instance.new("UICorner", header).CornerRadius = UDim.new(0, 12)
label(header, "♛  JULIAN CHAT", 17, UDim2.fromOffset(14, 0), UDim2.new(1, -112, 1, 0), GOLD, Enum.Font.GothamBold)
local menuButton = Instance.new("TextButton")
menuButton.Name = "MenuButton"
menuButton.Size = UDim2.fromOffset(28, 28)
menuButton.Position = UDim2.new(1, -76, 0, 9)
menuButton.BackgroundColor3 = Color3.fromRGB(45, 37, 24)
menuButton.Text = "☰"
menuButton.TextColor3 = GOLD
menuButton.TextSize = 16
menuButton.Font = Enum.Font.GothamBold
menuButton.Parent = header
Instance.new("UICorner", menuButton).CornerRadius = UDim.new(0, 7)
local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(30, 28)
close.Position = UDim2.new(1, -39, 0, 9)
close.BackgroundColor3 = Color3.fromRGB(45, 35, 20)
close.Text = "×"
close.TextColor3 = WHITE
close.TextSize = 20
close.Font = Enum.Font.GothamBold
close.Parent = header
Instance.new("UICorner", close).CornerRadius = UDim.new(0, 7)

local subtitle = label(main, "CHAT  •  CONNECT  •  ENJOY", 9, UDim2.fromOffset(15, 53), UDim2.new(1, -30, 0, 15), MUTED, Enum.Font.GothamMedium)

local messages = Instance.new("ScrollingFrame")
messages.Name = "Messages"
messages.Position = UDim2.fromOffset(12, 76)
messages.Size = UDim2.new(1, -24, 1, -132)
messages.BackgroundColor3 = PANEL
messages.BackgroundTransparency = 0.15
messages.BorderSizePixel = 0
messages.ScrollBarThickness = 3
messages.ScrollBarImageColor3 = GOLD
messages.CanvasSize = UDim2.fromOffset(0, 0)
messages.Parent = main
Instance.new("UICorner", messages).CornerRadius = UDim.new(0, 8)
local messageLayout = Instance.new("UIListLayout")
messageLayout.Padding = UDim.new(0, 7)
messageLayout.SortOrder = Enum.SortOrder.LayoutOrder
messageLayout.Parent = messages
messageLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
    messages.CanvasSize = UDim2.fromOffset(0, messageLayout.AbsoluteContentSize.Y + 12)
end)

local function addMessage(name, text)
    local item = Instance.new("Frame")
    item.Size = UDim2.new(1, -12, 0, 48)
    item.BackgroundColor3 = Color3.fromRGB(31, 30, 29)
    item.BorderSizePixel = 0
    item.Parent = messages
    Instance.new("UICorner", item).CornerRadius = UDim.new(0, 7)
    label(item, name, 11, UDim2.fromOffset(9, 5), UDim2.new(1, -18, 0, 15), GOLD, Enum.Font.GothamBold)
    local body = label(item, text, 11, UDim2.fromOffset(9, 22), UDim2.new(1, -18, 0, 18), WHITE)
    body.TextTruncate = Enum.TextTruncate.AtEnd
end

addMessage("JULIAN CHAT", "Welcome! This is your new chat interface.")
addMessage("SYSTEM", "Choose a size using the controls below.")

local bottom = Instance.new("Frame")
bottom.BackgroundTransparency = 1
bottom.Position = UDim2.new(0, 12, 1, -48)
bottom.Size = UDim2.new(1, -24, 0, 36)
bottom.Parent = main
local input = Instance.new("TextBox")
input.Size = UDim2.new(1, -78, 1, 0)
input.BackgroundColor3 = PANEL
input.BorderSizePixel = 0
input.PlaceholderText = "Chat feature can be connected in your own game..."
input.PlaceholderColor3 = MUTED
input.Text = ""
input.TextColor3 = WHITE
input.Font = Enum.Font.Gotham
input.TextSize = 10
input.ClearTextOnFocus = false
input.Parent = bottom
Instance.new("UICorner", input).CornerRadius = UDim.new(0, 7)
local send = Instance.new("TextButton")
send.Size = UDim2.new(0, 70, 1, 0)
send.Position = UDim2.new(1, -70, 0, 0)
send.BackgroundColor3 = GOLD
send.Text = "SEND"
send.TextColor3 = BLACK
send.Font = Enum.Font.GothamBold
send.TextSize = 11
send.Parent = bottom
Instance.new("UICorner", send).CornerRadius = UDim.new(0, 7)
send.MouseButton1Click:Connect(function()
    if input.Text:match("%S") then
        addMessage(player.DisplayName, input.Text)
        input.Text = ""
    end
end)

-- Size presets
local presets = {
    {name = "S", size = UDim2.fromOffset(310, 230)},
    {name = "M", size = UDim2.fromOffset(390, 285)},
    {name = "L", size = UDim2.fromOffset(500, 360)},
}
local presetBar = Instance.new("Frame")
presetBar.Name = "SizePresets"
presetBar.BackgroundTransparency = 1
presetBar.Position = UDim2.new(1, -126, 0, 51)
presetBar.Size = UDim2.fromOffset(112, 22)
presetBar.Parent = main
local presetLayout = Instance.new("UIListLayout")
presetLayout.FillDirection = Enum.FillDirection.Horizontal
presetLayout.HorizontalAlignment = Enum.HorizontalAlignment.Right
presetLayout.Padding = UDim.new(0, 4)
presetLayout.Parent = presetBar
for _, preset in ipairs(presets) do
    local b = Instance.new("TextButton")
    b.Size = UDim2.fromOffset(34, 21)
    b.BackgroundColor3 = Color3.fromRGB(45, 37, 24)
    b.Text = preset.name
    b.TextColor3 = GOLD
    b.Font = Enum.Font.GothamBold
    b.TextSize = 10
    b.Parent = presetBar
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 5)
    b.MouseButton1Click:Connect(function()
        TweenService:Create(main, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Size = preset.size}):Play()
    end)
end


-- Compact menu: safe, local UI actions inspired by the reference chat buttons.
local favorites = {}
local menuPanel = Instance.new("Frame")
menuPanel.Name = "MenuPanel"
menuPanel.Size = UDim2.fromOffset(178, 220)
menuPanel.Position = UDim2.new(1, -190, 0, 49)
menuPanel.BackgroundColor3 = PANEL
menuPanel.BorderSizePixel = 0
menuPanel.Visible = false
menuPanel.ZIndex = 20
menuPanel.Parent = main
Instance.new("UICorner", menuPanel).CornerRadius = UDim.new(0, 9)
local menuStroke = Instance.new("UIStroke", menuPanel)
menuStroke.Color = GOLD
menuStroke.Transparency = 0.25
local menuTitle = label(menuPanel, "JULIAN MENU", 10, UDim2.fromOffset(10, 7), UDim2.new(1, -20, 0, 18), GOLD, Enum.Font.GothamBold)
menuTitle.ZIndex = 21
local menuList = Instance.new("UIListLayout")
menuList.Padding = UDim.new(0, 5)
menuList.SortOrder = Enum.SortOrder.LayoutOrder
menuList.Parent = menuPanel
local menuPadding = Instance.new("UIPadding", menuPanel)
menuPadding.PaddingTop = UDim.new(0, 29)
menuPadding.PaddingLeft = UDim.new(0, 8)
menuPadding.PaddingRight = UDim.new(0, 8)
menuPadding.PaddingBottom = UDim.new(0, 8)
local function menuItem(text, callback)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, 0, 0, 27)
    b.BackgroundColor3 = Color3.fromRGB(39, 35, 29)
    b.BorderSizePixel = 0
    b.Text = text
    b.TextColor3 = WHITE
    b.Font = Enum.Font.GothamMedium
    b.TextSize = 10
    b.AutoButtonColor = true
    b.ZIndex = 21
    b.Parent = menuPanel
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 6)
    b.MouseButton1Click:Connect(callback)
    return b
end
local function popup(titleText, bodyText)
    local box = Instance.new("Frame")
    box.Name = "InfoPopup"
    box.AnchorPoint = Vector2.new(0.5, 0.5)
    box.Position = UDim2.fromScale(0.5, 0.5)
    box.Size = UDim2.new(1, -34, 0, 142)
    box.BackgroundColor3 = Color3.fromRGB(17, 17, 19)
    box.BorderSizePixel = 0
    box.ZIndex = 40
    box.Parent = main
    Instance.new("UICorner", box).CornerRadius = UDim.new(0, 9)
    local edge = Instance.new("UIStroke", box)
    edge.Color = GOLD
    local title = label(box, titleText, 12, UDim2.fromOffset(10, 8), UDim2.new(1, -20, 0, 20), GOLD, Enum.Font.GothamBold)
    title.ZIndex = 41
    local body = label(box, bodyText, 10, UDim2.fromOffset(10, 34), UDim2.new(1, -20, 1, -70), WHITE)
    body.TextWrapped = true
    body.TextYAlignment = Enum.TextYAlignment.Top
    body.ZIndex = 41
    local done = Instance.new("TextButton")
    done.Size = UDim2.fromOffset(58, 24)
    done.Position = UDim2.new(1, -68, 1, -32)
    done.BackgroundColor3 = GOLD
    done.Text = "إغلاق"
    done.TextColor3 = BLACK
    done.Font = Enum.Font.GothamBold
    done.TextSize = 10
    done.ZIndex = 41
    done.Parent = box
    Instance.new("UICorner", done).CornerRadius = UDim.new(0, 6)
    done.MouseButton1Click:Connect(function() box:Destroy() end)
end
menuItem("المتصلون", function()
    local names = {}
    for _, plr in ipairs(Players:GetPlayers()) do table.insert(names, plr.DisplayName .. "  (@" .. plr.Name .. ")") end
    table.sort(names)
    popup("اللاعبون الموجودون", #names > 0 and table.concat(names, "\n") or "ماكو لاعبين حالياً.")
    menuPanel.Visible = false
end)
menuItem("بحث بالرسائل", function()
    local query = input.Text:lower()
    if query == "" then
        popup("بحث الرسائل", "اكتب كلمة البحث بمربع الرسالة أولاً، وبعدها اضغط بحث.")
    else
        local hits = {}
        for _, item in ipairs(messages:GetChildren()) do
            if item:IsA("Frame") then
                for _, child in ipairs(item:GetChildren()) do
                    if child:IsA("TextLabel") and child.Text:lower():find(query, 1, true) then
                        table.insert(hits, child.Text)
                    end
                end
            end
        end
        popup("نتائج البحث", #hits > 0 and table.concat(hits, "\n") or "ما لكيت نتيجة مطابقة.")
    end
    menuPanel.Visible = false
end)
menuItem("المفضلة", function()
    local list = {}
    for _, value in ipairs(favorites) do table.insert(list, value) end
    popup("الرسائل المفضلة", #list > 0 and table.concat(list, "\n") or "بعد ما ضفت رسائل للمفضلة.")
    menuPanel.Visible = false
end)
menuItem("إضافة آخر رسالة للمفضلة", function()
    local lastText = nil
    for _, item in ipairs(messages:GetChildren()) do
        if item:IsA("Frame") then
            for _, child in ipairs(item:GetChildren()) do
                if child:IsA("TextLabel") and child.Position.Y.Offset >= 20 then lastText = child.Text end
            end
        end
    end
    if lastText then table.insert(favorites, lastText) end
    popup("المفضلة", lastText and "انضافت آخر رسالة للمفضلة." or "ماكو رسالة حتى نضيفها.")
    menuPanel.Visible = false
end)
menuItem("مساعدة", function()
    popup("مساعدة JULIAN CHAT", "هاي نسخة واجهة تجريبية. الرسائل وقائمة اللاعبين والمفضلة محلية للعرض فقط، وماكو اتصال بخادم أو صلاحيات إدارة فعلية.")
    menuPanel.Visible = false
end)
menuItem("تنظيف رسائلي", function()
    for _, item in ipairs(messages:GetChildren()) do if item:IsA("Frame") then item:Destroy() end end
    popup("تنظيف الشات", "انمسحت الرسائل الظاهرة بهالواجهة فقط.")
    menuPanel.Visible = false
end)
menuButton.MouseButton1Click:Connect(function() menuPanel.Visible = not menuPanel.Visible end)

-- Drag the window by its header.
local dragging, dragStart, startPos
header.InputBegan:Connect(function(inputObj)
    if inputObj.UserInputType == Enum.UserInputType.MouseButton1 or inputObj.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = inputObj.Position
        startPos = main.Position
    end
end)
UserInputService.InputChanged:Connect(function(inputObj)
    if dragging and (inputObj.UserInputType == Enum.UserInputType.MouseMovement or inputObj.UserInputType == Enum.UserInputType.Touch) then
        local delta = inputObj.Position - dragStart
        main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)
UserInputService.InputEnded:Connect(function(inputObj)
    if inputObj.UserInputType == Enum.UserInputType.MouseButton1 or inputObj.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

close.MouseButton1Click:Connect(function() main.Visible = false end)
local reopen = Instance.new("TextButton")
reopen.Name = "ReopenButton"
reopen.Size = UDim2.fromOffset(42, 42)
reopen.Position = UDim2.new(0, 18, 0.5, -21)
reopen.BackgroundColor3 = BLACK
reopen.Text = "♛"
reopen.TextColor3 = GOLD
reopen.TextSize = 22
reopen.Font = Enum.Font.GothamBold
reopen.Visible = false
reopen.Parent = gui
Instance.new("UICorner", reopen).CornerRadius = UDim.new(1, 0)
local reopenStroke = Instance.new("UIStroke", reopen)
reopenStroke.Color = GOLD
close.MouseButton1Click:Connect(function() reopen.Visible = true end)
reopen.MouseButton1Click:Connect(function() main.Visible = true; reopen.Visible = false end)
