-- 🌌 NovaX Neon GUI by Ратмир
-- Стиль: Cyber Night / Violet Glow

local TweenService = game:GetService("TweenService")

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "NovaX_NeonGUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = game.CoreGui

-- Фоновый слой с плавным свечением
local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(1, 0, 1, 0)
MainFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
MainFrame.BackgroundTransparency = 0.4
MainFrame.Parent = ScreenGui

-- 🔹 Левая панель (Tabs)
local TabsFrame = Instance.new("Frame")
TabsFrame.Size = UDim2.new(0.25, 0, 1, 0)
TabsFrame.BackgroundColor3 = Color3.fromRGB(25, 0, 40)
TabsFrame.BackgroundTransparency = 0.3
TabsFrame.BorderSizePixel = 0
TabsFrame.Parent = MainFrame
TabsFrame.ClipsDescendants = true

-- Неоновое свечение по краям панели
local GlowLeft = Instance.new("ImageLabel")
GlowLeft.Size = UDim2.new(1, 60, 1, 60)
GlowLeft.Position = UDim2.new(0, -30, 0, -30)
GlowLeft.BackgroundTransparency = 1
GlowLeft.Image = "rbxassetid://5028857084"
GlowLeft.ImageColor3 = Color3.fromRGB(180, 0, 255)
GlowLeft.ImageTransparency = 0.8
GlowLeft.ZIndex = 0
GlowLeft.Parent = TabsFrame

local TabsTitle = Instance.new("TextLabel")
TabsTitle.Text = "Editor"
TabsTitle.Font = Enum.Font.GothamBold
TabsTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
TabsTitle.TextSize = 24
TabsTitle.BackgroundTransparency = 1
TabsTitle.Position = UDim2.new(0.05, 0, 0.03, 0)
TabsTitle.Parent = TabsFrame

-- 📄 Пример вкладок
local ScrollingFrame = Instance.new("ScrollingFrame")
ScrollingFrame.Size = UDim2.new(1, 0, 0.8, 0)
ScrollingFrame.Position = UDim2.new(0, 0, 0.12, 0)
ScrollingFrame.BackgroundTransparency = 1
ScrollingFrame.ScrollBarThickness = 4
ScrollingFrame.Parent = TabsFrame

for i = 1, 5 do
	local Tab = Instance.new("TextButton")
	Tab.Size = UDim2.new(0.9, 0, 0, 30)
	Tab.Position = UDim2.new(0.05, 0, 0, (i-1)*35)
	Tab.BackgroundColor3 = Color3.fromRGB(35, 0, 70)
	Tab.Text = "New tab " .. i
	Tab.TextColor3 = Color3.fromRGB(220, 200, 255)
	Tab.Font = Enum.Font.Gotham
	Tab.TextSize = 18
	Tab.AutoButtonColor = false
	Tab.BackgroundTransparency = 0.15
	Tab.Parent = ScrollingFrame
end

-- 🔸 Правая панель (Редактор кода)
local CodeFrame = Instance.new("Frame")
CodeFrame.Size = UDim2.new(0.75, 0, 1, 0)
CodeFrame.Position = UDim2.new(0.25, 0, 0, 0)
CodeFrame.BackgroundColor3 = Color3.fromRGB(15, 0, 25)
CodeFrame.BackgroundTransparency = 0.3
CodeFrame.BorderSizePixel = 0
CodeFrame.Parent = MainFrame

local GlowRight = GlowLeft:Clone()
GlowRight.Parent = CodeFrame

local CodeLabel = Instance.new("TextLabel")
CodeLabel.Size = UDim2.new(0.9, 0, 0.9, 0)
CodeLabel.Position = UDim2.new(0.05, 0, 0.05, 0)
CodeLabel.BackgroundTransparency = 1
CodeLabel.Text = "-- Enter Lua code here"
CodeLabel.Font = Enum.Font.Code
CodeLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
CodeLabel.TextXAlignment = Enum.TextXAlignment.Left
CodeLabel.TextYAlignment = Enum.TextYAlignment.Top
CodeLabel.TextWrapped = true
CodeLabel.TextSize = 20
CodeLabel.Parent = CodeFrame

-- ⚙️ Плавающее меню справа
local FloatFrame = Instance.new("Frame")
FloatFrame.Size = UDim2.new(0, 60, 0, 200)
FloatFrame.Position = UDim2.new(0.96, 0, 0.4, 0)
FloatFrame.BackgroundTransparency = 1
FloatFrame.Parent = MainFrame

local Buttons = {
	{Color = Color3.fromRGB(160, 100, 255), Icon = "rbxassetid://7072724538"},
	{Color = Color3.fromRGB(110, 70, 220), Icon = "rbxassetid://7072721294"},
	{Color = Color3.fromRGB(160, 0, 255), Icon = "rbxassetid://7072706620"},
}

for i, btnData in ipairs(Buttons) do
	local Btn = Instance.new("ImageButton")
	Btn.Size = UDim2.new(0, 50, 0, 50)
	Btn.Position = UDim2.new(0, 0, 0, (i-1)*65)
	Btn.Image = btnData.Icon
	Btn.ImageColor3 = Color3.fromRGB(255, 255, 255)
	Btn.BackgroundColor3 = btnData.Color
	Btn.BackgroundTransparency = 0.2
	Btn.BorderSizePixel = 0
	Btn.AutoButtonColor = false
	Btn.Parent = FloatFrame
	Btn.ImageTransparency = 0.1
	Btn.ZIndex = 5

	-- анимация при наведении
	Btn.MouseEnter:Connect(function()
		TweenService:Create(Btn, TweenInfo.new(0.2), {Size = UDim2.new(0, 58, 0, 58)}):Play()
	end)
	Btn.MouseLeave:Connect(function()
		TweenService:Create(Btn, TweenInfo.new(0.2), {Size = UDim2.new(0, 50, 0, 50)}):Play()
	end)
end
