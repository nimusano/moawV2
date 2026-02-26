-- Финальная версия с исправленным аимом и уменьшенными кнопками
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local Lighting = game:GetService("Lighting")

local player = Players.LocalPlayer
local PlayerGui = player:WaitForChild("PlayerGui")

-- Удаляем старый GUI
if PlayerGui:FindFirstChild("UltraPremiumUI") then
PlayerGui.UltraPremiumUI:Destroy()
end

-- ===== ScreenGui =====
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "UltraPremiumUI"
ScreenGui.Parent = PlayerGui
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

-- ===== Blur =====
local blur = Instance.new("BlurEffect")
blur.Size = 0
blur.Parent = Lighting

-- ===== Кнопка вызова GUI =====
local OpenButton = Instance.new("ImageButton")
OpenButton.Size = UDim2.new(0, 60, 0, 60)
OpenButton.Position = UDim2.new(0.05, 0, 0.4, 0)
OpenButton.BackgroundColor3 = Color3.fromRGB(18,18,28)
OpenButton.Image = "rbxassetid://94191239902896"
OpenButton.Parent = ScreenGui
OpenButton.AutoButtonColor = false
OpenButton.ZIndex = 10

local btnCorner = Instance.new("UICorner", OpenButton)
btnCorner.CornerRadius = UDim.new(1,0)

local btnStroke = Instance.new("UIStroke", OpenButton)
btnStroke.Thickness = 2
btnStroke.Color = Color3.fromRGB(120, 80, 255)
btnStroke.Transparency = 0.2

-- Hover animation
OpenButton.MouseEnter:Connect(function()
TweenService:Create(OpenButton, TweenInfo.new(0.18, Enum.EasingStyle.Quad), {
Size = UDim2.new(0, 68, 0, 68)
}):Play()
end)
OpenButton.MouseLeave:Connect(function()
TweenService:Create(OpenButton, TweenInfo.new(0.18, Enum.EasingStyle.Quad), {
Size = UDim2.new(0, 60, 0, 60)
}):Play()
end)

-- Dragging
local dragging = false
local dragInput, dragStart, startPos
local function update(input)
local delta = input.Position - dragStart
OpenButton.Position = UDim2.new(
startPos.X.Scale,
startPos.X.Offset + delta.X,
startPos.Y.Scale,
startPos.Y.Offset + delta.Y
)
end

OpenButton.InputBegan:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 or
input.UserInputType == Enum.UserInputType.Touch then
dragging = true
dragStart = input.Position
startPos = OpenButton.Position
input.Changed:Connect(function()
if input.UserInputState == Enum.UserInputState.End then
dragging = false
end
end)
end
end)

OpenButton.InputChanged:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseMovement or
input.UserInputType == Enum.UserInputType.Touch then
dragInput = input
end
end)

UserInputService.InputChanged:Connect(function(input)
if input == dragInput and dragging then
update(input)
end
end)

-- ===== Главное окно =====
local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 380, 0, 420) -- компактный размер
MainFrame.Position = UDim2.new(0.5,0,0.5,0)
MainFrame.AnchorPoint = Vector2.new(0.5,0.5)
MainFrame.BackgroundColor3 = Color3.fromRGB(15,15,25)
MainFrame.Visible = false
MainFrame.Parent = ScreenGui

local corner = Instance.new("UICorner", MainFrame)
corner.CornerRadius = UDim.new(0, 18)

local stroke = Instance.new("UIStroke", MainFrame)
stroke.Thickness = 2
stroke.Color = Color3.fromRGB(110, 70, 255)
stroke.Transparency = 0.3

local gradient = Instance.new("UIGradient", MainFrame)
gradient.Color = ColorSequence.new{
ColorSequenceKeypoint.new(0, Color3.fromRGB(50,0,120)),
ColorSequenceKeypoint.new(1, Color3.fromRGB(15,15,30))
}

-- Заголовок
local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1,0,0,40)
Title.Position = UDim2.new(0,0,0,0)
Title.BackgroundTransparency = 1
Title.Text = "вбити маму дуда"
Title.Font = Enum.Font.GothamBold
Title.TextScaled = true
Title.TextColor3 = Color3.fromRGB(255,255,255)
Title.Parent = MainFrame

-- ===== Tabs =====
local SectionsFrame = Instance.new("Frame")
SectionsFrame.Size = UDim2.new(1,-20,0,35)
SectionsFrame.Position = UDim2.new(0,10,0,50)
SectionsFrame.BackgroundTransparency = 1
SectionsFrame.Parent = MainFrame

local function createTab(name,xPos)
local btn = Instance.new("TextButton")
btn.Size = UDim2.new(0,100,1,0)
btn.Position = UDim2.new(0,xPos,0,0)
btn.Text = name
btn.Font = Enum.Font.GothamBold
btn.TextScaled = true
btn.BackgroundColor3 = Color3.fromRGB(40,40,60)
btn.TextColor3 = Color3.new(1,1,1)
btn.Parent = SectionsFrame
Instance.new("UICorner", btn).CornerRadius = UDim.new(0,12)
return btn
end

local MAIN_Tab = createTab("MAIN",0)
local FARM_Tab = createTab("FARM",110)
local AFK_Tab = createTab("ANTI-AFK",220)

-- Frames for content
local MainContent = Instance.new("Frame")
MainContent.Size = UDim2.new(1,-20,1,-100)
MainContent.Position = UDim2.new(0,10,0,90)
MainContent.BackgroundTransparency = 1
MainContent.Parent = MainFrame

local FarmContent = Instance.new("Frame")
FarmContent.Size = UDim2.new(1,-20,1,-100)
FarmContent.Position = UDim2.new(0,10,0,90)
FarmContent.BackgroundTransparency = 1
FarmContent.Visible = false
FarmContent.Parent = MainFrame

local AFKContent = Instance.new("Frame")
AFKContent.Size = UDim2.new(1,-20,1,-100)
AFKContent.Position = UDim2.new(0,10,0,90)
AFKContent.BackgroundTransparency = 1
AFKContent.Visible = false
AFKContent.Parent = MainFrame

local function showTab(tab)
MainContent.Visible = (tab == MAIN_Tab)
FarmContent.Visible = (tab == FARM_Tab)
AFKContent.Visible = (tab == AFK_Tab)
end
MAIN_Tab.MouseButton1Click:Connect(function() showTab(MAIN_Tab) end)
FARM_Tab.MouseButton1Click:Connect(function() showTab(FARM_Tab) end)
AFK_Tab.MouseButton1Click:Connect(function() showTab(AFK_Tab) end)

-- ================= MAIN =================
local SpeedLabel = Instance.new("TextLabel")
SpeedLabel.Size = UDim2.new(1,0,0,35)
SpeedLabel.Position = UDim2.new(0,0,0,0)
SpeedLabel.BackgroundTransparency = 1
SpeedLabel.Text = "Speed: 16"
SpeedLabel.TextColor3 = Color3.fromRGB(255,255,255)
SpeedLabel.TextScaled = true
SpeedLabel.Font = Enum.Font.Gotham
SpeedLabel.Parent = MainContent

local SliderBar = Instance.new("Frame")
SliderBar.Size = UDim2.new(1,0,0,10)
SliderBar.Position = UDim2.new(0,0,0,50)
SliderBar.BackgroundColor3 = Color3.fromRGB(60,60,80)
SliderBar.Parent = MainContent
Instance.new("UICorner", SliderBar).CornerRadius = UDim.new(1,0)

local SliderFill = Instance.new("Frame")
SliderFill.Size = UDim2.new(0.1,0,1,0)
SliderFill.BackgroundColor3 = Color3.fromRGB(120,80,255)
SliderFill.Parent = SliderBar
Instance.new("UICorner", SliderFill).CornerRadius = UDim.new(1,0)

local minSpeed = 16
local maxSpeed = 150
local function setSpeed(percent)
local speed = math.floor(minSpeed + (maxSpeed - minSpeed) * percent)
local char = player.Character
if char and char:FindFirstChild("Humanoid") then
char.Humanoid.WalkSpeed = speed
end
SpeedLabel.Text = "Speed: "..speed
end

SliderBar.InputBegan:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
local connection
connection = UserInputService.InputChanged:Connect(function(move)
if move.UserInputType == Enum.UserInputType.MouseMovement or move.UserInputType == Enum.UserInputType.Touch then
local percent = math.clamp((move.Position.X - SliderBar.AbsolutePosition.X)/SliderBar.AbsoluteSize.X,0,1)
SliderFill.Size = UDim2.new(percent,0,1,0)
setSpeed(percent)
end
end)
input.Changed:Connect(function()
if input.UserInputState == Enum.UserInputState.End then
connection:Disconnect()
end
end)
end
end)

-- ================= FARM =================
local Scroll = Instance.new("ScrollingFrame")
Scroll.Size = UDim2.new(1,0,0.78,0)
Scroll.Position = UDim2.new(0,0,0,0)
Scroll.CanvasSize = UDim2.new(0,0,0,0)
Scroll.ScrollBarThickness = 6
Scroll.BackgroundTransparency = 1
Scroll.Parent = FarmContent

local UIList = Instance.new("UIListLayout", Scroll)
UIList.Padding = UDim.new(0,5)
UIList.SortOrder = Enum.SortOrder.LayoutOrder

-- Обновление CanvasSize по контенту
UIList:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
Scroll.CanvasSize = UDim2.new(0,0,0, UIList.AbsoluteContentSize.Y + 8)
end)

local playersButtons = {} -- map name -> button
local selectedPlayers = {} -- name -> true
local modeNearest = false
local lookConnection
local headOffset = Vector3.new(0, 1.5, 0)

local function getNearestAmongSelected(hrp)
local closest, sd = nil, math.huge
for name,_ in pairs(selectedPlayers) do
local plr = Players:FindFirstChild(name)
if plr and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
local dist = (plr.Character.HumanoidRootPart.Position - hrp.Position).Magnitude
if dist < sd then sd = dist; closest = plr end
end
end
return closest
end

local function getNearestOverall(hrp)
local closest, sd = nil, math.huge
for _,plr in pairs(Players:GetPlayers()) do
if plr ~= player and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
local dist = (plr.Character.HumanoidRootPart.Position - hrp.Position).Magnitude
if dist < sd then sd = dist; closest = plr end
end
end
return closest
end

-- === ЗАМЕНЁННЫЙ AIM (встроен как startLooking / stopLooking) ===
local function startLooking()
	if lookConnection then return end

	lookConnection = RunService.RenderStepped:Connect(function()
		local char = player.Character
		if not char or not char:FindFirstChild("HumanoidRootPart") then return end
		local hrp = char.HumanoidRootPart

		local targetPlayer = nil

		if modeNearest then
			targetPlayer = getNearestOverall(hrp)
		else
			targetPlayer = getNearestAmongSelected(hrp)
		end

		if targetPlayer and targetPlayer.Character and targetPlayer.Character:FindFirstChild("HumanoidRootPart") then
			local targetHRP = targetPlayer.Character.HumanoidRootPart

			workspace.CurrentCamera.CameraType = Enum.CameraType.Scriptable

			local camPos = hrp.Position - (workspace.CurrentCamera.CFrame.LookVector * 8) + Vector3.new(0,3,0)
			local targetPos = targetHRP.Position + headOffset

			workspace.CurrentCamera.CFrame = CFrame.new(camPos, targetPos)
		end
	end)
end

local function stopLooking()
if lookConnection then
lookConnection:Disconnect()
lookConnection = nil
end
workspace.CurrentCamera.CameraType = Enum.CameraType.Custom
end

local idx = 0
local function createPlayerButton(plr)
if plr == player then return end
-- если уже есть — обновим текст
if playersButtons[plr.Name] and playersButtons[plr.Name].Parent then
playersButtons[plr.Name].Text = plr.Name
return
end

idx = idx + 1  
local btn = Instance.new("TextButton")  
btn.Size = UDim2.new(1,-10,0,30)  
btn.Text = plr.Name  
btn.TextScaled = true  
btn.Font = Enum.Font.Gotham  
btn.BackgroundColor3 = Color3.fromRGB(60,60,90)  
btn.TextColor3 = Color3.fromRGB(255,255,255)  
btn.LayoutOrder = idx  
btn.Parent = Scroll  

Instance.new("UICorner", btn).CornerRadius = UDim.new(0,8)  

playersButtons[plr.Name] = btn  

btn.MouseButton1Click:Connect(function()  
	-- toggle selection  
	if selectedPlayers[plr.Name] then  
		selectedPlayers[plr.Name] = nil  
		btn.BackgroundColor3 = Color3.fromRGB(60,60,90)  
	else  
		selectedPlayers[plr.Name] = true  
		btn.BackgroundColor3 = Color3.fromRGB(50,150,50)  
	end  
	modeNearest = false  
	-- если есть выбранные — включаем лук  
	if next(selectedPlayers) ~= nil then  
		startLooking()  
	end  
end)

end

-- очистка и ресет индекса и все кнопки (например при реконструкции)
local function rebuildPlayerList()
-- удаляем старое содержимое
for name,btn in pairs(playersButtons) do
if btn and btn.Parent then btn:Destroy() end
end
playersButtons = {}
idx = 0
-- создаём снова
for _,plr in ipairs(Players:GetPlayers()) do
createPlayerButton(plr)
end
end

Players.PlayerAdded:Connect(function(plr)
createPlayerButton(plr)
end)
Players.PlayerRemoving:Connect(function(plr)
-- удаляем кнопку и снятие выбора
if playersButtons[plr.Name] then
playersButtons[plr.Name]:Destroy()
playersButtons[plr.Name] = nil
end
selectedPlayers[plr.Name] = nil
-- пересобираем layout order (удобно просто rebuild)
task.defer(rebuildPlayerList)
end)

-- Buttons: Nearest, Select All, Stop All
local btnArea = Instance.new("Frame", FarmContent)
btnArea.Size = UDim2.new(1,0,0,60)
btnArea.Position = UDim2.new(0,0,0.78,0)
btnArea.BackgroundTransparency = 1
-- уменьшил размеры и поправил позиции, чтобы не вылазило
local NearestBtn = Instance.new("TextButton", btnArea)
NearestBtn.Size = UDim2.new(0.30,0,1,0)
NearestBtn.Position = UDim2.new(0,0,0,0)
NearestBtn.Text = "NEAREST"
NearestBtn.Font = Enum.Font.GothamBold
NearestBtn.TextScaled = true
NearestBtn.BackgroundColor3 = Color3.fromRGB(100,70,200)
NearestBtn.TextColor3 = Color3.new(1,1,1)
Instance.new("UICorner", NearestBtn).CornerRadius = UDim.new(0,8)

local SelectAllBtn = Instance.new("TextButton", btnArea)
SelectAllBtn.Size = UDim2.new(0.40,0,1,0)
SelectAllBtn.Position = UDim2.new(0.31,6,0,0)
SelectAllBtn.Text = "SELECT ALL"
SelectAllBtn.Font = Enum.Font.GothamBold
SelectAllBtn.TextScaled = true
SelectAllBtn.BackgroundColor3 = Color3.fromRGB(70,120,70)
SelectAllBtn.TextColor3 = Color3.new(1,1,1)
Instance.new("UICorner", SelectAllBtn).CornerRadius = UDim.new(0,8)

local StopAllBtn = Instance.new("TextButton", btnArea)
StopAllBtn.Size = UDim2.new(0.28,0,1,0)
StopAllBtn.Position = UDim2.new(0.73,6,0,0)
StopAllBtn.Text = "STOP ALL"
StopAllBtn.Font = Enum.Font.GothamBold
StopAllBtn.TextScaled = true
StopAllBtn.BackgroundColor3 = Color3.fromRGB(150,50,50)
StopAllBtn.TextColor3 = Color3.new(1,1,1)
Instance.new("UICorner", StopAllBtn).CornerRadius = UDim.new(0,8)

NearestBtn.MouseButton1Click:Connect(function()
modeNearest = true
-- убедимся, что look loop запущен
startLooking()
-- визуальная подсказка: подсветим кнопку на короткое время
NearestBtn.BackgroundColor3 = Color3.fromRGB(60,160,60)
task.delay(0.2, function() if NearestBtn and NearestBtn.Parent then NearestBtn.BackgroundColor3 = Color3.fromRGB(100,70,200) end end)
end)

SelectAllBtn.MouseButton1Click:Connect(function()
-- пометить всех игроков (кроме себя)
for _,plr in pairs(Players:GetPlayers()) do
if plr ~= player then
selectedPlayers[plr.Name] = true
if playersButtons[plr.Name] and playersButtons[plr.Name].Parent then
playersButtons[plr.Name].BackgroundColor3 = Color3.fromRGB(50,150,50)
end
end
end
modeNearest = false
startLooking()
end)

StopAllBtn.MouseButton1Click:Connect(function()
modeNearest = false
selectedPlayers = {}
-- сбросить цвет всех кнопок
for name,btn in pairs(playersButtons) do
if btn and btn.Parent then
btn.BackgroundColor3 = Color3.fromRGB(60,60,90)
end
end
stopLooking()
end)

-- ================= ANTI-AFK =================
local antiAFKEnabled = false
local AFKBtn = Instance.new("TextButton")
AFKBtn.Size = UDim2.new(0,150,0,36)
AFKBtn.Position = UDim2.new(0,10,0,10)
AFKBtn.Text = "ANTI-AFK: OFF"
AFKBtn.TextScaled = true
AFKBtn.Font = Enum.Font.GothamBold
AFKBtn.BackgroundColor3 = Color3.fromRGB(150,50,50)
AFKBtn.TextColor3 = Color3.fromRGB(255,255,255)
AFKBtn.Parent = AFKContent
Instance.new("UICorner", AFKBtn).CornerRadius = UDim.new(0,12)

AFKBtn.MouseButton1Click:Connect(function()
antiAFKEnabled = not antiAFKEnabled
if antiAFKEnabled then
AFKBtn.Text = "ANTI-AFK: ON"
AFKBtn.BackgroundColor3 = Color3.fromRGB(50,150,50)
else
AFKBtn.Text = "ANTI-AFK: OFF"
AFKBtn.BackgroundColor3 = Color3.fromRGB(150,50,50)
end
end)

player.Idled:Connect(function()
if antiAFKEnabled then
local VirtualUser = game:GetService("VirtualUser")
VirtualUser:CaptureController()
VirtualUser:ClickButton2(Vector2.new())
end
end)

-- ===== Открытие/закрытие GUI =====
local opened = false
local function openMenu()
MainFrame.Visible = true
TweenService:Create(MainFrame, TweenInfo.new(0.28, Enum.EasingStyle.Back), {Size = UDim2.new(0,380,0,320)}):Play()
TweenService:Create(blur, TweenInfo.new(0.28), {Size = 12}):Play()
-- переключим вкладку на FARM (можешь убрать)
showTab(FARM_Tab)
end

local function closeMenu()
TweenService:Create(MainFrame, TweenInfo.new(0.24, Enum.EasingStyle.Quint), {Size = UDim2.new(0,0,0,0)}):Play()
TweenService:Create(blur, TweenInfo.new(0.24), {Size = 0}):Play()
task.delay(0.24, function() MainFrame.Visible = false end)
end

OpenButton.MouseButton1Click:Connect(function()
opened = not opened
if opened then openMenu() else closeMenu() end
end)

-- initial build
rebuildPlayerList()
-- ==============================
-- FARM 2 TAB + FORCE BUTTONS
-- ==============================

-- 1️⃣ Расширяем GUI по ширине
MainFrame.Size = UDim2.new(0, 480, 0, 420)

-- 2️⃣ Сдвигаем существующие вкладки если нужно
-- (если кнопки налазят — увеличиваем область вкладок)
SectionsFrame.Size = UDim2.new(1, -20, 0, 35)

-- 3️⃣ Создаём вкладку FARM 2
local FARM2_Tab = Instance.new("TextButton")
FARM2_Tab.Size = UDim2.new(0,100,1,0)
FARM2_Tab.Position = UDim2.new(0,330,0,0)
FARM2_Tab.Text = "FARM 2"
FARM2_Tab.Font = Enum.Font.GothamBold
FARM2_Tab.TextScaled = true
FARM2_Tab.BackgroundColor3 = Color3.fromRGB(40,40,60)
FARM2_Tab.TextColor3 = Color3.new(1,1,1)
FARM2_Tab.Parent = SectionsFrame
Instance.new("UICorner", FARM2_Tab).CornerRadius = UDim.new(0,12)

-- 4️⃣ Создаём контент вкладки FARM 2
local Farm2Content = Instance.new("Frame")
Farm2Content.Size = UDim2.new(1,-20,1,-100)
Farm2Content.Position = UDim2.new(0,10,0,90)
Farm2Content.BackgroundTransparency = 1
Farm2Content.Visible = false
Farm2Content.Parent = MainFrame

-- 5️⃣ Обновляем showTab чтобы видел новую вкладку
local oldShowTab = showTab
function showTab(tab)
	oldShowTab(tab)
	Farm2Content.Visible = (tab == FARM2_Tab)
end

FARM2_Tab.MouseButton1Click:Connect(function()
	showTab(FARM2_Tab)
end)

-- ==============================
-- FORCE SYSTEM
-- ==============================

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local PlayerGui = game.Players.LocalPlayer:WaitForChild("PlayerGui")

local bindables = ReplicatedStorage:WaitForChild("Bindables")
local powerEvent = bindables:WaitForChild("Power")

local function getPowerFrame()
	return PlayerGui:FindFirstChild("PowerGui", true)
end

local function setPower(target)
	local powerGui = getPowerFrame()
	if not powerGui then return end
	
	local frame = powerGui:FindFirstChild("PowerLevelFrame", true)
	if not frame then return end
	
	local current = 0
	for i = 1,10 do
		local p = frame:FindFirstChild("Power"..i)
		if p and p:FindFirstChild("ActiveGradient") and p.ActiveGradient.Enabled then
			current = i
		end
	end
	
	if current < target then
		for i = current+1, target do
			powerEvent:Fire("Increase")
			task.wait(0.05)
		end
	elseif current > target then
		for i = current-1, target, -1 do
			powerEvent:Fire("Decrease")
			task.wait(0.05)
		end
	end
end

-- ==============================
-- КНОПКИ
-- ==============================

local Force1 = Instance.new("TextButton")
Force1.Size = UDim2.new(0.4,0,0,40)
Force1.Position = UDim2.new(0.1,0,0.2,0)
Force1.Text = "FORCE 1: OFF"
Force1.Font = Enum.Font.GothamBold
Force1.TextScaled = true
Force1.BackgroundColor3 = Color3.fromRGB(150,50,50)
Force1.TextColor3 = Color3.new(1,1,1)
Force1.Parent = Farm2Content
Instance.new("UICorner", Force1).CornerRadius = UDim.new(0,12)

local Force10 = Instance.new("TextButton")
Force10.Size = UDim2.new(0.4,0,0,40)
Force10.Position = UDim2.new(0.55,0,0.2,0)
Force10.Text = "FORCE 10: OFF"
Force10.Font = Enum.Font.GothamBold
Force10.TextScaled = true
Force10.BackgroundColor3 = Color3.fromRGB(150,50,50)
Force10.TextColor3 = Color3.new(1,1,1)
Force10.Parent = Farm2Content
Instance.new("UICorner", Force10).CornerRadius = UDim.new(0,12)

local mode = 0

local function updateButtons()
	if mode == 1 then
		Force1.Text = "FORCE 1: ON"
		Force1.BackgroundColor3 = Color3.fromRGB(50,150,50)
		Force10.Text = "FORCE 10: OFF"
		Force10.BackgroundColor3 = Color3.fromRGB(150,50,50)
	elseif mode == 10 then
		Force10.Text = "FORCE 10: ON"
		Force10.BackgroundColor3 = Color3.fromRGB(50,150,50)
		Force1.Text = "FORCE 1: OFF"
		Force1.BackgroundColor3 = Color3.fromRGB(150,50,50)
	else
		Force1.Text = "FORCE 1: OFF"
		Force10.Text = "FORCE 10: OFF"
		Force1.BackgroundColor3 = Color3.fromRGB(150,50,50)
		Force10.BackgroundColor3 = Color3.fromRGB(150,50,50)
	end
end

Force1.MouseButton1Click:Connect(function()
	mode = (mode == 1) and 0 or 1
	updateButtons()
end)

Force10.MouseButton1Click:Connect(function()
	mode = (mode == 10) and 0 or 10
	updateButtons()
end)

-- постоянная проверка
game:GetService("RunService").RenderStepped:Connect(function()
	if mode == 1 then
		setPower(1)
	elseif mode == 10 then
		setPower(10)
	end
end)
-- ==============================
-- AUTO DISCONNECT
-- ==============================
local autoDisconnectEnabled = false

local AutoDisconnectBtn = Instance.new("TextButton")
AutoDisconnectBtn.Size = UDim2.new(0, 180, 0, 36)
AutoDisconnectBtn.Position = UDim2.new(0, 10, 0, 60) -- под кнопкой ANTI-AFK
AutoDisconnectBtn.Text = "AUTO DISCONNECT: OFF"
AutoDisconnectBtn.TextScaled = true
AutoDisconnectBtn.Font = Enum.Font.GothamBold
AutoDisconnectBtn.BackgroundColor3 = Color3.fromRGB(150,50,50)
AutoDisconnectBtn.TextColor3 = Color3.fromRGB(255,255,255)
AutoDisconnectBtn.Parent = AFKContent
Instance.new("UICorner", AutoDisconnectBtn).CornerRadius = UDim.new(0,12)

AutoDisconnectBtn.MouseButton1Click:Connect(function()
    autoDisconnectEnabled = not autoDisconnectEnabled
    if autoDisconnectEnabled then
        AutoDisconnectBtn.Text = "AUTO DISCONNECT: ON"
        AutoDisconnectBtn.BackgroundColor3 = Color3.fromRGB(50,150,50)
    else
        AutoDisconnectBtn.Text = "AUTO DISCONNECT: OFF"
        AutoDisconnectBtn.BackgroundColor3 = Color3.fromRGB(150,50,50)
    end
end)

-- проверка выхода игроков
Players.PlayerRemoving:Connect(function(plr)
    if autoDisconnectEnabled then
        -- если осталось меньше 2 игроков (например ты один)
        if #Players:GetPlayers() <= 1 then
            -- кикнуть себя или выдать предупреждение
            player:Kick("Auto Disconnect: сервер почти пуст")
        end
    end
end)
