```lua
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

if PlayerGui:FindFirstChild("GriddlePlay") then
	PlayerGui.GriddlePlay:Destroy()
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "GriddlePlay"
ScreenGui.ResetOnSpawn = false
ScreenGui.DisplayOrder = 101
ScreenGui.Parent = PlayerGui

local BG = Color3.fromRGB(18, 18, 24)
local TOP = Color3.fromRGB(24, 24, 32)
local CARD = Color3.fromRGB(30, 30, 40)
local PURPLE = Color3.fromRGB(165, 55, 253)
local WHITE = Color3.fromRGB(245, 245, 250)
local GRAY = Color3.fromRGB(170, 170, 185)

local function Style(frame, r, t)
	local c = Instance.new("UICorner")
	c.CornerRadius = UDim.new(0, r or 10)
	c.Parent = frame
	local s = Instance.new("UIStroke")
	s.Color = PURPLE
	s.Thickness = t or 1.5
	s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	s.Parent = frame
end

local function Drag(bar, obj)
	local dragging, dragInput, dragStart, startPos
	bar.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			dragStart = input.Position
			startPos = obj.Position
			input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then
					dragging = false
				end
			end)
		end
	end)
	bar.InputChanged:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
			dragInput = input
		end
	end)
	UserInputService.InputChanged:Connect(function(input)
		if input == dragInput and dragging then
			local delta = input.Position - dragStart
			obj.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
		end
	end)
end

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0.46, 0, 0.54, 0)
MainFrame.Position = UDim2.new(0.52, 0, 0.22, 0)
MainFrame.BackgroundColor3 = BG
MainFrame.ClipsDescendants = true
MainFrame.Parent = ScreenGui
Style(MainFrame, 14, 2.5)

local TopBar = Instance.new("Frame")
TopBar.Size = UDim2.new(1, 0, 0, 36)
TopBar.BackgroundColor3 = TOP
TopBar.BorderSizePixel = 0
TopBar.Parent = MainFrame

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(0.65, 0, 1, 0)
Title.Position = UDim2.new(0, 12, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "GRIDDLE | АВТО"
Title.Font = Enum.Font.GothamBold
Title.TextSize = 14
Title.TextColor3 = PURPLE
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = TopBar

local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 26, 0, 26)
CloseBtn.Position = UDim2.new(1, -32, 0.5, -13)
CloseBtn.BackgroundColor3 = CARD
CloseBtn.Text = "X"
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.TextSize = 13
CloseBtn.TextColor3 = Color3.fromRGB(255, 85, 85)
CloseBtn.Parent = TopBar
Style(CloseBtn, 7, 1.2)

local MinBtn = Instance.new("TextButton")
MinBtn.Size = UDim2.new(0, 26, 0, 26)
MinBtn.Position = UDim2.new(1, -64, 0.5, -13)
MinBtn.BackgroundColor3 = CARD
MinBtn.Text = "-"
MinBtn.Font = Enum.Font.GothamBold
MinBtn.TextSize = 16
MinBtn.TextColor3 = WHITE
MinBtn.Parent = TopBar
Style(MinBtn, 7, 1.2)
Drag(TopBar, MainFrame)

local MiniFrame = Instance.new("TextButton")
MiniFrame.Size = UDim2.new(0, 130, 0, 34)
MiniFrame.Position = UDim2.new(0.52, 0, 0.14, 0)
MiniFrame.BackgroundColor3 = BG
MiniFrame.Text = "⚡ Авто"
MiniFrame.Font = Enum.Font.GothamBold
MiniFrame.TextSize = 13
MiniFrame.TextColor3 = WHITE
MiniFrame.Visible = false
MiniFrame.Parent = ScreenGui
Style(MiniFrame, 16, 2)
Drag(MiniFrame, MiniFrame)

MinBtn.MouseButton1Click:Connect(function()
	MainFrame.Visible = false
	MiniFrame.Visible = true
end)

MiniFrame.MouseButton1Click:Connect(function()
	MiniFrame.Visible = false
	MainFrame.Visible = true
end)

local Scroll = Instance.new("ScrollingFrame")
Scroll.Size = UDim2.new(1, -16, 1, -44)
Scroll.Position = UDim2.new(0, 8, 0, 40)
Scroll.BackgroundTransparency = 1
Scroll.ScrollBarThickness = 3
Scroll.ScrollBarImageColor3 = PURPLE
Scroll.Parent = MainFrame

local List = Instance.new("UIListLayout")
List.Padding = UDim.new(0, 6)
List.Parent = Scroll

List:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
	Scroll.CanvasSize = UDim2.new(0, 0, 0, List.AbsoluteContentSize.Y + 8)
end)

local function AddToggle(text, callback)
	local state = false
	local Btn = Instance.new("TextButton")
	Btn.Size = UDim2.new(1, -4, 0, 35)
	Btn.BackgroundColor3 = CARD
	Btn.Text = ""
	Btn.Parent = Scroll
	Style(Btn, 8, 1)

	local Label = Instance.new("TextLabel")
	Label.Size = UDim2.new(0.74, 0, 1, 0)
	Label.Position = UDim2.new(0, 10, 0, 0)
	Label.BackgroundTransparency = 1
	Label.Text = text
	Label.Font = Enum.Font.GothamSemibold
	Label.TextSize = 11
	Label.TextColor3 = WHITE
	Label.TextXAlignment = Enum.TextXAlignment.Left
	Label.Parent = Btn

	local Status = Instance.new("TextLabel")
	Status.Size = UDim2.new(0.22, 0, 1, 0)
	Status.Position = UDim2.new(0.75, 0, 0, 0)
	Status.BackgroundTransparency = 1
	Status.Text = "ВЫКЛ"
	Status.Font = Enum.Font.GothamBold
	Status.TextSize = 11
	Status.TextColor3 = GRAY
	Status.TextXAlignment = Enum.TextXAlignment.Right
	Status.Parent = Btn

	Btn.MouseButton1Click:Connect(function()
		state = not state
		Status.Text = state and "ВКЛ" or "ВЫКЛ"
		Status.TextColor3 = state and PURPLE or GRAY
		callback(state)
	end)
end

local States = {
	Fix = false,
	Loot = false,
	Parry = false,
	Inst = false,
	InfStam = false,
	FastReg = false,
	Sprint = false,
	AntiSlow = false,
	NoFall = false,
	Ghost = false
}

local function SetGhost(on)
	local ch = LocalPlayer.Character
	if not ch then return end
	for _, p in ipairs(ch:GetDescendants()) do
		if (p:IsA("BasePart") or p:IsA("Decal")) and p.Name ~= "HumanoidRootPart" then
			p.Transparency = on and 0.85 or 0
		end
	end
end

AddToggle("15. Авто-починка генераторов", function(v) States.Fix = v end)
AddToggle("16. Авто-сбор лута рядом", function(v) States.Loot = v end)
AddToggle("22. Авто-блок / парирование", function(v) States.Parry = v end)
AddToggle("25. Мгновенное нажатие (Без E)", function(v)
	States.Inst = v
	for _, pr in ipairs(workspace:GetDescendants()) do
		if pr:IsA("ProximityPrompt") then
			pr.HoldDuration = v and 0 or 0.5
		end
	end
end)
AddToggle("26. Бесконечная стамина", function(v) States.InfStam = v end)
AddToggle("27. Мгновенный реген стамины", function(v) States.FastReg = v end)
AddToggle("28. Авто-спринт (Всегда бег)", function(v) States.Sprint = v end)
AddToggle("33. Анти-замедление", function(v) States.AntiSlow = v end)
AddToggle("34. Без урона от падения", function(v) States.NoFall = v end)
AddToggle("35. Невидимость (Ghost Mode)", function(v) States.Ghost = v SetGhost(v) end)

local PanicBtn = Instance.new("TextButton")
PanicBtn.Size = UDim2.new(1, -4, 0, 36)
PanicBtn.BackgroundColor3 = Color3.fromRGB(160, 25, 45)
PanicBtn.Text = "45. ПАНИКА (ВЫКЛЮЧИТЬ ВСЁ)"
PanicBtn.Font = Enum.Font.GothamBold
PanicBtn.TextSize = 11
PanicBtn.TextColor3 = WHITE
PanicBtn.Parent = Scroll
Style(PanicBtn, 8, 1.5)

PanicBtn.MouseButton1Click:Connect(function()
	for k in pairs(States) do States[k] = false end
	SetGhost(false)
	if PlayerGui:FindFirstChild("GriddleVis") then
		PlayerGui.GriddleVis:Destroy()
	end
	ScreenGui:Destroy()
end)

local SMod = nil
task.spawn(function()
	for _, o in ipairs(ReplicatedStorage:GetDescendants()) do
		if o:IsA("ModuleScript") and o.Name == "Sprinting" then
			local ok, m = pcall(require, o)
			if ok and type(m) == "table" then
				SMod = m
				break
			end
		end
	end
end)

task.spawn(function()
	while ScreenGui and ScreenGui.Parent do
		local ch = LocalPlayer.Character
		local r = ch and ch:FindFirstChild("HumanoidRootPart")
		if r and (States.Fix or States.Loot) then
			for _, pr in ipairs(workspace:GetDescendants()) do
				if pr:IsA("ProximityPrompt") and pr.Enabled then
					local pt = pr.Parent:IsA("BasePart") and pr.Parent or pr.Parent:FindFirstChildWhichIsA("BasePart")
					if pt and (pt.Position - r.Position).Magnitude <= 14 then
						local isGen = pr.Parent.Name:find("Generator") or (pr.Parent.Parent and pr.Parent.Parent.Name:find("Generator"))
						if (States.Fix and isGen) or (States.Loot and not isGen) then
							pcall(function() pr:InputHoldBegin() end)
						end
					end
				end
			end
		end
		task.wait(0.35)
	end
end)

RunService.Heartbeat:Connect(function()
	if not ScreenGui or not ScreenGui.Parent then return end
	local ch = LocalPlayer.Character
	local h = ch and ch:FindFirstChildOfClass("Humanoid")
	local r = ch and ch:FindFirstChild("HumanoidRootPart")

	if States.InfStam or States.FastReg then
		if SMod then
			if SMod.Stamina ~= nil then SMod.Stamina = SMod.MaxStamina or 100 end
			if States.FastReg and SMod.StaminaGain ~= nil then SMod.StaminaGain = 100 end
		end
		if LocalPlayer:GetAttribute("Stamina") ~= nil then LocalPlayer:SetAttribute("Stamina", 100) end
		if ch and ch:GetAttribute("Stamina") ~= nil then ch:SetAttribute("Stamina", 100) end
	end

	if h then
		if States.AntiSlow and h.WalkSpeed < 16 then h.WalkSpeed = 16 end
		if States.Sprint and h.MoveDirection.Magnitude > 0 and h.WalkSpeed < 24 then h.WalkSpeed = 24 end
		if States.NoFall and h:GetState() == Enum.HumanoidStateType.Freefall then
			h:ChangeState(Enum.HumanoidStateType.Running)
		end
	end

	if States.Parry and r and ch then
		local pf = workspace:FindFirstChild("Players")
		local kl = pf and pf:FindFirstChild("Killers")
		if kl then
			for _, m in ipairs(kl:GetChildren()) do
				local kr = m:FindFirstChild("HumanoidRootPart")
				if kr and (kr.Position - r.Position).Magnitude < 10 then
					local tool = ch:FindFirstChildOfClass("Tool")
