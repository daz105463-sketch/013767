-- DAZ_Hub - قوائم رجعت + زر Z ينبض وله حركة
local Players = game:GetService("Players")
local SoundService = game:GetService("SoundService")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
local gui = Instance.new("ScreenGui")
gui.Name = "DAZ_HUB"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.Parent = PlayerGui
local function tween(obj, props, t, style)
local tw = TweenService:Create(obj, TweenInfo.new(t or 0.3, style or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), props)
tw:Play() return tw
end
local function corner(obj, r)
local c = Instance.new("UICorner") c.CornerRadius = UDim.new(0, r or 12) c.Parent = obj return c
end
local function stroke(obj, col, th)
local s = Instance.new("UIStroke") s.Color = col s.Thickness = th or 1 s.Parent = obj return s
end
local function click()
local s = Instance.new("Sound")
s.SoundId = "rbxassetid://130776150"
s.Volume = 0.6
s.PlaybackSpeed = 1.2
s.Parent = SoundService
s:Play()
game:GetService("Debris"):AddItem(s, 0.5)
end
local function openSfx()
local s = Instance.new("Sound")
s.SoundId = "rbxassetid://130776150"
s.Volume = 0.7
s.PlaybackSpeed = 0.8
s.Parent = SoundService
s:Play()
game:GetService("Debris"):AddItem(s, 0.5)
end
local topBar = Instance.new("Frame")
topBar.Position = UDim2.new(0.5, -170, 0, 10)
topBar.Size = UDim2.new(0, 340, 0, 38)
topBar.BackgroundColor3 = Color3.fromRGB(12, 2, 6)
topBar.BackgroundTransparency = 0.2
topBar.ZIndex = 20
topBar.Parent = gui
corner(topBar, 19) stroke(topBar, Color3.fromRGB(255, 45, 85), 1)
local topBtn = Instance.new("TextButton")
topBtn.Position = UDim2.new(0, 6, 0, 4)
topBtn.Size = UDim2.new(0, 30, 0, 30)
topBtn.BackgroundColor3 = Color3.fromRGB(255, 45, 85)
topBtn.Text = "D"
topBtn.Font = Enum.Font.GothamBlack
topBtn.TextSize = 16
topBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
topBtn.ZIndex = 21
topBtn.Parent = topBar
corner(topBtn, 15)
local topTitle = Instance.new("TextLabel")
topTitle.Position = UDim2.new(0, 42, 0, 0)
topTitle.Size = UDim2.new(0, 80, 0, 38)
topTitle.BackgroundTransparency = 1
topTitle.Text = "DAZ"
topTitle.Font = Enum.Font.GothamBlack
topTitle.TextSize = 16
topTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
topTitle.TextXAlignment = Enum.TextXAlignment.Left
topTitle.ZIndex = 21
topTitle.Parent = topBar
local topOnline = Instance.new("TextLabel")
topOnline.Position = UDim2.new(0, 120, 0, 0)
topOnline.Size = UDim2.new(0, 100, 0, 38)
topOnline.BackgroundTransparency = 1
topOnline.Text = "• ONLINE"
topOnline.Font = Enum.Font.GothamBold
topOnline.TextSize = 10
topOnline.TextColor3 = Color3.fromRGB(120, 255, 150)
topOnline.TextXAlignment = Enum.TextXAlignment.Left
topOnline.ZIndex = 21
topOnline.Parent = topBar
local topArrow = Instance.new("TextLabel")
topArrow.Position = UDim2.new(1, -30, 0, 0)
topArrow.Size = UDim2.new(0, 30, 0, 38)
topArrow.BackgroundTransparency = 1
topArrow.Text = "▼"
topArrow.Font = Enum.Font.GothamBold
topArrow.TextSize = 12
topArrow.TextColor3 = Color3.fromRGB(255, 255, 255)
topArrow.ZIndex = 21
topArrow.Parent = topBar
local function miniFrame(x, txt)
local f = Instance.new("Frame")
f.Position = UDim2.new(1, x, 0, 10)
f.Size = UDim2.new(0, 86, 0, 30)
f.BackgroundColor3 = Color3.fromRGB(12, 2, 6)
f.BackgroundTransparency = 0.2
f.ZIndex = 20
f.Parent = gui
corner(f, 15) stroke(f, Color3.fromRGB(255, 45, 85), 0.8)
local l = Instance.new("TextLabel")
l.Size = UDim2.new(1, 0, 1, 0)
l.BackgroundTransparency = 1
l.Text = txt
l.Font = Enum.Font.GothamBold
l.TextSize = 10
l.TextColor3 = Color3.fromRGB(255, 255, 255)
l.ZIndex = 21
l.Parent = f
return l
end
local fpsLbl = miniFrame(-282, "🎯 FPS 60")
local pingLbl = miniFrame(-190, "📶 Ping 80")
local playersLbl = miniFrame(-98, "👥 1 / 12")
task.spawn(function()
while gui.Parent do
pcall(function()
fpsLbl.Text = "🎯 FPS 60"
pingLbl.Text = "📶 Ping "..math.random(45, 95)
playersLbl.Text = "👥 "..#Players:GetPlayers().." / 12"
end)
task.wait(1)
end
end)
local notifHolder = Instance.new("Frame")
notifHolder.AnchorPoint = Vector2.new(1, 0)
notifHolder.Position = UDim2.new(1, -10, 0, 50)
notifHolder.Size = UDim2.new(0, 280, 0, 300)
notifHolder.BackgroundTransparency = 1
notifHolder.ZIndex = 30
notifHolder.Parent = gui
local function showNotif(title, msg)
local f = Instance.new("Frame")
f.Size = UDim2.new(1, 0, 0, 58)
f.BackgroundColor3 = Color3.fromRGB(16, 4, 10)
f.ZIndex = 31
f.Parent = notifHolder
corner(f, 12) stroke(f, Color3.fromRGB(255, 45, 85), 1)
local t = Instance.new("TextLabel")
t.Position = UDim2.new(0, 12, 0, 6)
t.Size = UDim2.new(1, -24, 0, 18)
t.BackgroundTransparency = 1
t.Text = title
t.Font = Enum.Font.GothamBold
t.TextSize = 12
t.TextColor3 = Color3.fromRGB(255, 255, 255)
t.TextXAlignment = Enum.TextXAlignment.Left
t.ZIndex = 32
t.Parent = f
local m = Instance.new("TextLabel")
m.Position = UDim2.new(0, 12, 0, 26)
m.Size = UDim2.new(1, -24, 0, 20)
m.BackgroundTransparency = 1
m.Text = msg
m.Font = Enum.Font.Gotham
m.TextSize = 11
m.TextColor3 = Color3.fromRGB(200, 200, 200)
m.TextXAlignment = Enum.TextXAlignment.Left
m.ZIndex = 32
m.Parent = f
local y = 0
for _, child in ipairs(notifHolder:GetChildren()) do
if child:IsA("Frame") then child.Position = UDim2.new(0, 0, 0, y) y = y + 66 end
end
task.delay(3, function()
if f.Parent then tween(f, {BackgroundTransparency = 1}, 0.3) task.wait(0.3) f:Destroy() end
end)
end
local main = Instance.new("Frame")
main.AnchorPoint = Vector2.new(0.5, 0.5)
main.Position = UDim2.new(0.5, 0, 0.5, 0)
main.Size = UDim2.new(0, 560, 0, 340)
main.BackgroundColor3 = Color3.fromRGB(16, 5, 11)
main.ZIndex = 10
main.Parent = gui
corner(main, 16) stroke(main, Color3.fromRGB(255, 45, 85), 1.2)
main.ClipsDescendants = true
do
local dragging, dragStart, startPos
main.InputBegan:Connect(function(i)
if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then dragging = true dragStart = i.Position startPos = main.Position end
end)
UserInputService.InputChanged:Connect(function(i)
if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
local d = i.Position - dragStart
main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
end
end)
UserInputService.InputEnded:Connect(function(i)
if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then dragging = false end
end)
end
local side = Instance.new("Frame")
side.Size = UDim2.new(0, 150, 1, 0)
side.BackgroundColor3 = Color3.fromRGB(22, 7, 14)
side.ZIndex = 11
side.Parent = main
corner(side, 16)
local sideLogo = Instance.new("TextLabel")
sideLogo.Position = UDim2.new(0, 0, 0, 12)
sideLogo.Size = UDim2.new(1, 0, 0, 30)
sideLogo.BackgroundTransparency = 1
sideLogo.Text = "DAZ"
sideLogo.Font = Enum.Font.GothamBlack
sideLogo.TextSize = 22
sideLogo.TextColor3 = Color3.fromRGB(255, 255, 255)
sideLogo.ZIndex = 12
sideLogo.Parent = side
local sideSub = Instance.new("TextLabel")
sideSub.Position = UDim2.new(0, 0, 0, 42)
sideSub.Size = UDim2.new(1, 0, 0, 14)
sideSub.BackgroundTransparency = 1
sideSub.Text = "HUB • v3.1"
sideSub.Font = Enum.Font.GothamBold
sideSub.TextSize = 8
sideSub.TextColor3 = Color3.fromRGB(255, 70, 110)
sideSub.ZIndex = 12
sideSub.Parent = side
local content = Instance.new("Frame")
content.Position = UDim2.new(0, 160, 0, 10)
content.Size = UDim2.new(1, -170, 1, -20)
content.BackgroundTransparency = 1
content.ZIndex = 11
content.Parent = main
local pages = {}
local function makePage(name)
local f = Instance.new("Frame")
f.Size = UDim2.new(1, 0, 1, 0)
f.BackgroundTransparency = 1
f.Visible = false
f.ZIndex = 12
f.Parent = content
pages[name] = f
return f
end
local homePage = makePage("Home")
local mapsPage = makePage("Maps")
local effectsPage = makePage("Effects")
local settingsPage = makePage("Settings")
local function show(pageName)
for n, f in pairs(pages) do f.Visible = (n == pageName) end
end
local menuBtns = {}
local function menuBtn(text, icon, pageName, y)
local b = Instance.new("TextButton")
b.Position = UDim2.new(0, 10, 0, y)
b.Size = UDim2.new(1, -20, 0, 38)
b.BackgroundColor3 = Color3.fromRGB(28, 9, 16)
b.Text = ""
b.ZIndex = 12
b.Parent = side
corner(b, 10)
local l = Instance.new("TextLabel")
l.Size = UDim2.new(1, 0, 1, 0)
l.BackgroundTransparency = 1
l.Text = icon.." "..text
l.Font = Enum.Font.GothamBold
l.TextSize = 12
l.TextColor3 = Color3.fromRGB(255, 255, 255)
l.TextXAlignment = Enum.TextXAlignment.Left
l.Position = UDim2.new(0, 10, 0, 0)
l.ZIndex = 13
l.Parent = b
b.MouseButton1Click:Connect(function()
click()
tween(b, {Size = UDim2.new(1, -14, 0, 42)}, 0.1)
task.wait(0.1)
tween(b, {Size = UDim2.new(1, -20, 0, 38)}, 0.1)
for _, bb in pairs(menuBtns) do bb.BackgroundColor3 = Color3.fromRGB(28, 9, 16) end
b.BackgroundColor3 = Color3.fromRGB(255, 45, 85)
show(pageName)
end)
table.insert(menuBtns, b)
return b
end
local homeBtn = menuBtn("Home", "🏠", "Home", 70)
local mapsBtn = menuBtn("Maps", "🗺️", "Maps", 114)
local effBtn = menuBtn("Effects", "✨", "Effects", 158)
local setBtn = menuBtn("Settings", "⚙️", "Settings", 202)
homeBtn.BackgroundColor3 = Color3.fromRGB(255, 45, 85)
local closeBtn = Instance.new("TextButton")
closeBtn.Position = UDim2.new(0, 10, 1, -48)
closeBtn.Size = UDim2.new(1, -20, 0, 38)
closeBtn.BackgroundColor3 = Color3.fromRGB(45, 10, 18)
closeBtn.Text = "✕ Close"
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 12
closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
closeBtn.ZIndex = 12
closeBtn.Parent = side
corner(closeBtn, 10)
local hTitle = Instance.new("TextLabel")
hTitle.Position = UDim2.new(0, 0, 0, 0)
hTitle.Size = UDim2.new(1, 0, 0, 28)
hTitle.BackgroundTransparency = 1
hTitle.Text = "DAZ • التغيرات"
hTitle.Font = Enum.Font.GothamBold
hTitle.TextSize = 16
hTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
hTitle.TextXAlignment = Enum.TextXAlignment.Left
hTitle.ZIndex = 13
hTitle.Parent = homePage
local hSub = Instance.new("TextLabel")
hSub.Position = UDim2.new(0, 0, 0, 30)
hSub.Size = UDim2.new(1, 0, 0, 18)
hSub.BackgroundTransparency = 1
hSub.Text = "آخر التغيرات في مابك"
hSub.Font = Enum.Font.Gotham
hSub.TextSize = 11
hSub.TextColor3 = Color3.fromRGB(180, 180, 180)
hSub.TextXAlignment = Enum.TextXAlignment.Left
hSub.ZIndex = 13
hSub.Parent = homePage
local changesScroll = Instance.new("ScrollingFrame")
changesScroll.Position = UDim2.new(0, 0, 0, 56)
changesScroll.Size = UDim2.new(1, 0, 1, -56)
changesScroll.BackgroundTransparency = 1
changesScroll.ScrollBarThickness = 3
changesScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
changesScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
changesScroll.ZIndex = 13
changesScroll.Parent = homePage
local cLay = Instance.new("UIListLayout") cLay.Padding = UDim.new(0, 8) cLay.Parent = changesScroll
local function changeCard(title, desc, date)
local f = Instance.new("Frame")
f.Size = UDim2.new(1, 0, 0, 64)
f.BackgroundColor3 = Color3.fromRGB(28, 9, 16)
f.ZIndex = 14
f.Parent = changesScroll
corner(f, 12) stroke(f, Color3.fromRGB(255, 45, 85), 0.6)
local dot = Instance.new("Frame")
dot.Position = UDim2.new(0, 12, 0, 12)
dot.Size = UDim2.new(0, 10, 0, 10)
dot.BackgroundColor3 = Color3.fromRGB(255, 45, 85)
dot.ZIndex = 15
dot.Parent = f
corner(dot, 5)
local t = Instance.new("TextLabel")
t.Position = UDim2.new(0, 30, 0, 6)
t.Size = UDim2.new(1, -90, 0, 20)
t.BackgroundTransparency = 1
t.Text = title
t.Font = Enum.Font.GothamBold
t.TextSize = 13
t.TextColor3 = Color3.fromRGB(255, 255, 255)
t.TextXAlignment = Enum.TextXAlignment.Left
t.ZIndex = 15
t.Parent = f
local dd = Instance.new("TextLabel")
dd.Position = UDim2.new(0, 30, 0, 28)
dd.Size = UDim2.new(1, -44, 0, 28)
dd.BackgroundTransparency = 1
dd.Text = desc
dd.Font = Enum.Font.Gotham
dd.TextSize = 11
dd.TextColor3 = Color3.fromRGB(180, 180, 180)
dd.TextXAlignment = Enum.TextXAlignment.Left
dd.TextYAlignment = Enum.TextYAlignment.Top
dd.TextWrapped = true
dd.ZIndex = 15
dd.Parent = f
local dt = Instance.new("TextLabel")
dt.Position = UDim2.new(1, -60, 0, 6)
dt.Size = UDim2.new(0, 50, 0, 16)
dt.BackgroundTransparency = 1
dt.Text = date
dt.Font = Enum.Font.GothamBold
dt.TextSize = 9
dt.TextColor3 = Color3.fromRGB(255, 70, 110)
dt.TextXAlignment = Enum.TextXAlignment.Right
dt.ZIndex = 15
dt.Parent = f
return f
end
changeCard("✨ تحميل جديد", "تحميل DAZ صار أجمل - 3 دوائر تدور + صوت فضاء", "جديد")
changeCard("🎮 قوائم رجعت", "القوائم رجعت - Home - Maps - Effects - Settings", "جديد")
changeCard("🗺️ مابات في اللوحة فوق", "المابات صارت في اللوحة فوق - تكبس وتتنقل", "جديد")
local mTitle = Instance.new("TextLabel")
mTitle.Position = UDim2.new(0, 0, 0, 0)
mTitle.Size = UDim2.new(1, 0, 0, 24)
mTitle.BackgroundTransparency = 1
mTitle.Text = "🎮 Supported Maps (6)"
mTitle.Font = Enum.Font.GothamBold
mTitle.TextSize = 14
mTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
mTitle.TextXAlignment = Enum.TextXAlignment.Left
mTitle.ZIndex = 13
mTitle.Parent = mapsPage
local mapsScroll = Instance.new("ScrollingFrame")
mapsScroll.Position = UDim2.new(0, 0, 0, 34)
mapsScroll.Size = UDim2.new(1, 0, 1, -34)
mapsScroll.BackgroundTransparency = 1
mapsScroll.ScrollBarThickness = 3
mapsScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
mapsScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
mapsScroll.ZIndex = 13
mapsScroll.Parent = mapsPage
local mLay = Instance.new("UIListLayout") mLay.Padding = UDim.new(0, 6) mLay.Parent = mapsScroll
local mapData = {
{"Lobby", "12.4K playing", Vector3.new(0, 10, 0)},
{"Parkour", "8.2K playing", Vector3.new(100, 10, 0)},
{"Obby 1", "6.1K playing", Vector3.new(-100, 10, 0)},
{"Obby 2", "5.4K playing", Vector3.new(0, 10, 100)},
{"Boss Arena", "3.9K playing", Vector3.new(0, 10, -100)},
{"Chill Zone", "2.1K playing", Vector3.new(200, 10, 200)},
}
local function teleportTo(md)
local char = LocalPlayer.Character
if char and char:FindFirstChild("HumanoidRootPart") then
char.HumanoidRootPart.CFrame = CFrame.new(md[3])
end
showNotif("تم التنقل", "رحت لماب: "..md[1])
end
for _, md in ipairs(mapData) do
local b = Instance.new("TextButton")
b.Size = UDim2.new(1, 0, 0, 44)
b.BackgroundColor3 = Color3.fromRGB(28, 9, 16)
b.Text = ""
b.Parent = mapsScroll
corner(b, 10)
local n = Instance.new("TextLabel")
n.Position = UDim2.new(0, 12, 0, 5)
n.Size = UDim2.new(1, -24, 0, 18)
n.BackgroundTransparency = 1
n.Text = "🗺️ "..md[1]
n.Font = Enum.Font.GothamBold
n.TextSize = 12
n.TextColor3 = Color3.fromRGB(255, 255, 255)
n.TextXAlignment = Enum.TextXAlignment.Left
n.Parent = b
local p = Instance.new("TextLabel")
p.Position = UDim2.new(0, 12, 0, 23)
p.Size = UDim2.new(1, -24, 0, 16)
p.BackgroundTransparency = 1
p.Text = "● "..md[2]
p.Font = Enum.Font.Gotham
p.TextSize = 10
p.TextColor3 = Color3.fromRGB(120, 255, 150)
p.TextXAlignment = Enum.TextXAlignment.Left
p.Parent = b
b.MouseButton1Click:Connect(function() click() teleportTo(md) end)
end
local eTitle = Instance.new("TextLabel")
eTitle.Position = UDim2.new(0, 0, 0, 0)
eTitle.Size = UDim2.new(1, 0, 0, 24)
eTitle.BackgroundTransparency = 1
eTitle.Text = "✨ Effects"
eTitle.Font = Enum.Font.GothamBold
eTitle.TextSize = 14
eTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
eTitle.TextXAlignment = Enum.TextXAlignment.Left
eTitle.ZIndex = 13
eTitle.Parent = effectsPage
local function effectBtn(text, y)
local b = Instance.new("TextButton")
b.Position = UDim2.new(0, 0, 0, y)
b.Size = UDim2.new(1, 0, 0, 42)
b.BackgroundColor3 = Color3.fromRGB(28, 9, 16)
b.Text = text
b.Font = Enum.Font.GothamBold
b.TextSize = 12
b.TextColor3 = Color3.fromRGB(255, 255, 255)
b.ZIndex = 13
b.Parent = effectsPage
corner(b, 10)
b.MouseButton1Click:Connect(function() click() showNotif("Effect", text.." - اشتغل!") end)
return b
end
effectBtn("🌟 Stars Effect", 34)
effectBtn("💫 Glow Effect", 82)
effectBtn("🔥 Fire Effect", 130)
effectBtn("🌈 Rainbow Effect", 178)
local sTitle = Instance.new("TextLabel")
sTitle.Position = UDim2.new(0, 0, 0, 0)
sTitle.Size = UDim2.new(1, 0, 0, 24)
sTitle.BackgroundTransparency = 1
sTitle.Text = "⚙️ Settings"
sTitle.Font = Enum.Font.GothamBold
sTitle.TextSize = 14
sTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
sTitle.TextXAlignment = Enum.TextXAlignment.Left
sTitle.ZIndex = 13
sTitle.Parent = settingsPage
local sBtn1 = Instance.new("TextButton")
sBtn1.Position = UDim2.new(0, 0, 0, 34)
sBtn1.Size = UDim2.new(1, 0, 0, 42)
sBtn1.BackgroundColor3 = Color3.fromRGB(255, 45, 85)
sBtn1.Text = "🔊 Sound: ON"
sBtn1.Font = Enum.Font.GothamBold
sBtn1.TextSize = 12
sBtn1.TextColor3 = Color3.fromRGB(255, 255, 255)
sBtn1.ZIndex = 13
sBtn1.Parent = settingsPage
corner(sBtn1, 10)
local soundOn = true
sBtn1.MouseButton1Click:Connect(function()
click()
soundOn = not soundOn
sBtn1.Text = soundOn and "🔊 Sound: ON" or "🔇 Sound: OFF"
showNotif("Settings", "الصوت صار "..(soundOn and "ON" or "OFF"))
end)
local mapsWin = Instance.new("Frame")
mapsWin.AnchorPoint = Vector2.new(0.5, 0.5)
mapsWin.Position = UDim2.new(0.5, 0, 0.5, 0)
mapsWin.Size = UDim2.new(0, 340, 0, 420)
mapsWin.BackgroundColor3 = Color3.fromRGB(16, 5, 11)
mapsWin.Visible = false
mapsWin.ZIndex = 15
mapsWin.Parent = gui
corner(mapsWin, 16) stroke(mapsWin, Color3.fromRGB(255, 45, 85), 1.2)
mapsWin.ClipsDescendants = true
do
local dragging, dragStart, startPos
mapsWin.InputBegan:Connect(function(i)
if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then dragging = true dragStart = i.Position startPos = mapsWin.Position end
end)
UserInputService.InputChanged:Connect(function(i)
if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
local d = i.Position - dragStart
mapsWin.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
end
end)
UserInputService.InputEnded:Connect(function(i)
if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then dragging = false end
end)
end
local mapsHead = Instance.new("TextLabel")
mapsHead.Position = UDim2.new(0, 14, 0, 12)
mapsHead.Size = UDim2.new(1, -60, 0, 24)
mapsHead.BackgroundTransparency = 1
mapsHead.Text = "🗺️ Maps"
mapsHead.Font = Enum.Font.GothamBlack
mapsHead.TextSize = 16
mapsHead.TextColor3 = Color3.fromRGB(255, 255, 255)
mapsHead.TextXAlignment = Enum.TextXAlignment.Left
mapsHead.ZIndex = 16
mapsHead.Parent = mapsWin
local mapsSub = Instance.new("TextLabel")
mapsSub.Position = UDim2.new(0, 14, 0, 36)
mapsSub.Size = UDim2.new(1, -28, 0, 16)
mapsSub.BackgroundTransparency = 1
mapsSub.Text = "اختر ماب وتنقل له"
mapsSub.Font = Enum.Font.Gotham
mapsSub.TextSize = 11
mapsSub.TextColor3 = Color3.fromRGB(180, 180, 180)
mapsSub.TextXAlignment = Enum.TextXAlignment.Left
mapsSub.ZIndex = 16
mapsSub.Parent = mapsWin
local mapsClose = Instance.new("TextButton")
mapsClose.Position = UDim2.new(1, -38, 0, 10)
mapsClose.Size = UDim2.new(0, 28, 0, 28)
mapsClose.BackgroundColor3 = Color3.fromRGB(45, 10, 18)
mapsClose.Text = "✕"
mapsClose.Font = Enum.Font.GothamBold
mapsClose.TextSize = 12
mapsClose.TextColor3 = Color3.fromRGB(255, 255, 255)
mapsClose.ZIndex = 17
mapsClose.Parent = mapsWin
corner(mapsClose, 8)
local mapsScroll2 = Instance.new("ScrollingFrame")
mapsScroll2.Position = UDim2.new(0, 12, 0, 60)
mapsScroll2.Size = UDim2.new(1, -24, 1, -72)
mapsScroll2.BackgroundTransparency = 1
mapsScroll2.ScrollBarThickness = 3
mapsScroll2.AutomaticCanvasSize = Enum.AutomaticSize.Y
mapsScroll2.CanvasSize = UDim2.new(0, 0, 0, 0)
mapsScroll2.ZIndex = 16
mapsScroll2.Parent = mapsWin
local mLay2 = Instance.new("UIListLayout") mLay2.Padding = UDim.new(0, 8) mLay2.Parent = mapsScroll2
for _, md in ipairs(mapData) do
local b = Instance.new("TextButton")
b.Size = UDim2.new(1, 0, 0, 56)
b.BackgroundColor3 = Color3.fromRGB(28, 9, 16)
b.Text = ""
b.Parent = mapsScroll2
corner(b, 12) stroke(b, Color3.fromRGB(255, 45, 85), 0.6)
local n = Instance.new("TextLabel")
n.Position = UDim2.new(0, 12, 0, 6)
n.Size = UDim2.new(1, -100, 0, 20)
n.BackgroundTransparency = 1
n.Text = "🗺️ "..md[1]
n.Font = Enum.Font.GothamBold
n.TextSize = 13
n.TextColor3 = Color3.fromRGB(255, 255, 255)
n.TextXAlignment = Enum.TextXAlignment.Left
n.Parent = b
local p = Instance.new("TextLabel")
p.Position = UDim2.new(0, 12, 0, 28)
p.Size = UDim2.new(1, -100, 0, 16)
p.BackgroundTransparency = 1
p.Text = "● "..md[2]
p.Font = Enum.Font.Gotham
p.TextSize = 10
p.TextColor3 = Color3.fromRGB(120, 255, 150)
p.TextXAlignment = Enum.TextXAlignment.Left
p.Parent = b
local go = Instance.new("TextLabel")
go.Position = UDim2.new(1, -70, 0, 12)
go.Size = UDim2.new(0, 58, 0, 30)
go.BackgroundColor3 = Color3.fromRGB(255, 45, 85)
go.Text = "تنقل ›"
go.Font = Enum.Font.GothamBold
go.TextSize = 11
go.TextColor3 = Color3.fromRGB(255, 255, 255)
go.Parent = b
corner(go, 8)
b.MouseButton1Click:Connect(function() click() teleportTo(md) end)
end
local optPanel = Instance.new("Frame")
optPanel.Position = UDim2.new(0.5, -170, 0, 54)
optPanel.Size = UDim2.new(0, 340, 0, 0)
optPanel.BackgroundColor3 = Color3.fromRGB(16, 5, 11)
optPanel.Visible = false
optPanel.ZIndex = 25
optPanel.Parent = gui
corner(optPanel, 14) stroke(optPanel, Color3.fromRGB(255, 45, 85), 1)
optPanel.ClipsDescendants = true
local isOpen = true
local mapsOpen = false
local function openMain()
isOpen = true openSfx()
main.Visible = true
main.Size = UDim2.new(0, 0, 0, 0)
tween(main, {Size = UDim2.new(0, 560, 0, 340)}, 0.4, Enum.EasingStyle.Back)
end
local function closeMain()
isOpen = false click()
tween(main, {Size = UDim2.new(0, 0, 0, 0)}, 0.2)
task.wait(0.2)
main.Visible = false
showNotif("Window Minimized", "الواجهة تصغرت - الفريمات باقية فوق")
end
local function openMaps()
mapsOpen = true openSfx()
mapsWin.Visible = true
mapsWin.Size = UDim2.new(0, 0, 0, 0)
tween(mapsWin, {Size = UDim2.new(0, 340, 0, 420)}, 0.4, Enum.EasingStyle.Back)
end
local function closeMaps()
mapsOpen = false click()
tween(mapsWin, {Size = UDim2.new(0, 0, 0, 0)}, 0.2)
task.wait(0.2)
mapsWin.Visible = false
end
local optOpen = false
local function toggleOpt()
optOpen = not optOpen
if optOpen then
optPanel.Visible = true
openSfx()
tween(optPanel, {Size = UDim2.new(0, 340, 0, 162)}, 0.3)
topArrow.Text = "▲"
else
click()
tween(optPanel, {Size = UDim2.new(0, 340, 0, 0)}, 0.2)
task.wait(0.2)
optPanel.Visible = false
topArrow.Text = "▼"
end
end
local function optBtn(text, y, func)
local b = Instance.new("TextButton")
b.Position = UDim2.new(0, 10, 0, y)
b.Size = UDim2.new(1, -20, 0, 44)
b.BackgroundColor3 = Color3.fromRGB(28, 9, 16)
b.Text = text
b.Font = Enum.Font.GothamBold
b.TextSize = 13
b.TextColor3 = Color3.fromRGB(255, 255, 255)
b.ZIndex = 26
b.Parent = optPanel
corner(b, 10)
b.MouseButton1Click:Connect(function() click() func() end)
return b
end
optBtn("📋 التغيرات", 10, function() toggleOpt() show("Home") if not isOpen then openMain() end end)
optBtn("🗺️ مابات - تنقل", 62, function() toggleOpt() if mapsOpen then closeMaps() else openMaps() end end)
optBtn("⚙️ الإعدادات", 114, function() toggleOpt() show("Settings") if not isOpen then openMain() end end)
topBtn.MouseButton1Click:Connect(toggleOpt)
topBar.InputBegan:Connect(function(i)
if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then toggleOpt() end
end)
closeBtn.MouseButton1Click:Connect(closeMain)
mapsClose.MouseButton1Click:Connect(closeMaps)
local openGlow = Instance.new("Frame")
openGlow.Position = UDim2.new(0, 6, 0.5, -31)
openGlow.Size = UDim2.new(0, 62, 0, 62)
openGlow.BackgroundColor3 = Color3.fromRGB(255, 45, 85)
openGlow.BackgroundTransparency = 0.7
openGlow.ZIndex = 19
openGlow.Parent = gui
corner(openGlow, 31)
local openBtn = Instance.new("TextButton")
openBtn.Position = UDim2.new(0, 12, 0.5, -25)
openBtn.Size = UDim2.new(0, 50, 0, 50)
openBtn.BackgroundColor3 = Color3.fromRGB(20, 3, 8)
openBtn.Text = ""
openBtn.ZIndex = 20
openBtn.Parent = gui
corner(openBtn, 25) stroke(openBtn, Color3.fromRGB(255, 45, 85), 2)
local openRing = Instance.new("Frame")
openRing.Position = UDim2.new(0, 12, 0.5, -25)
openRing.Size = UDim2.new(0, 50, 0, 50)
openRing.BackgroundTransparency = 1
openRing.ZIndex = 20
openRing.Parent = gui
corner(openRing, 25) stroke(openRing, Color3.fromRGB(255, 120, 150), 1)
local zLab = Instance.new("TextLabel")
zLab.Position = UDim2.new(0, 12, 0.5, -25)
zLab.Size = UDim2.new(0, 50, 0, 50)
zLab.BackgroundTransparency = 1
zLab.Text = "Z"
zLab.Font = Enum.Font.GothamBlack
zLab.TextSize = 26
zLab.TextColor3 = Color3.fromRGB(255, 50, 90)
zLab.ZIndex = 21
zLab.Parent = gui
task.spawn(function()
while gui.Parent do
tween(zLab, {TextSize = 36, TextColor3 = Color3.fromRGB(255, 20, 60)}, 0.14)
tween(openBtn, {Size = UDim2.new(0, 56, 0, 56), Position = UDim2.new(0, 9, 0.5, -28)}, 0.14)
tween(openGlow, {Size = UDim2.new(0, 72, 0, 72), Position = UDim2.new(0, 1, 0.5, -36), BackgroundTransparency = 0.85}, 0.14)
task.wait(0.14)
tween(zLab, {TextSize = 26, TextColor3 = Color3.fromRGB(255, 50, 90)}, 0.14)
tween(openBtn, {Size = UDim2.new(0, 50, 0, 50), Position = UDim2.new(0, 12, 0.5, -25)}, 0.14)
tween(openGlow, {Size = UDim2.new(0, 62, 0, 62), Position = UDim2.new(0, 6, 0.5, -31), BackgroundTransparency = 0.7}, 0.14)
task.wait(0.14)
tween(zLab, {TextSize = 32}, 0.12)
task.wait(0.12)
tween(zLab, {TextSize = 26}, 0.12)
task.wait(0.7)
end
end)
task.spawn(function()
while gui.Parent do
openRing.Rotation = openRing.Rotation + 3
task.wait(0.03)
end
end)
local function toggleMain()
if isOpen then
tween(openBtn, {Rotation = 180}, 0.3)
tween(zLab, {Rotation = 180}, 0.3)
task.wait(0.1)
closeMain()
task.wait(0.2)
tween(openBtn, {Rotation = 0}, 0.3)
tween(zLab, {Rotation = 0}, 0.3)
zLab.Text = "Z"
else
tween(openBtn, {Rotation = -180}, 0.3)
tween(zLab, {Rotation = -180}, 0.3)
tween(openBtn, {Position = UDim2.new(0, 12, 0.5, -35)}, 0.15)
task.wait(0.15)
tween(openBtn, {Position = UDim2.new(0, 12, 0.5, -25)}, 0.15)
openMain()
task.wait(0.2)
tween(openBtn, {Rotation = 0}, 0.3)
tween(zLab, {Rotation = 0}, 0.3)
zLab.Text = "Z"
end
end
openBtn.MouseButton1Click:Connect(toggleMain)
zLab.InputBegan:Connect(function(i)
if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then toggleMain() end
end)
show("Home")
main.Visible = false
isOpen = false
task.delay(3.5, function()
openMain()
showNotif("Welcome Back", "نورت يا "..LocalPlayer.DisplayName.." - DAZ جاهز!")
end)
UserInputService.InputBegan:Connect(function(inp, gpe)
if gpe then return end
if inp.KeyCode == Enum.KeyCode.K then toggleMain() end
if inp.KeyCode == Enum.KeyCode.M then
if mapsOpen then closeMaps() else openMaps() end
end
end)
print("DAZ HUB Loaded OK")
