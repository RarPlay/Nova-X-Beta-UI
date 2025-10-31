-- 🌌 NovaX Neon GUI by Ратмир
-- Стиль: Cyber Night / Violet Glow (Fullscreen)
-- ТИП СКРИПТА: LocalScript (должен быть в StarterPlayerScripts или StarterGui)

local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local Players = game:GetService("Players")

-- 🔥 ГАРАНТИРОВАННАЯ ИНИЦИАЛИЗАЦИЯ ДЛЯ LOCALSCRIPT
print("[NovaX] Initializing GUI...")

-- Ждем пока игрок полностью загрузится
local localPlayer = Players.LocalPlayer
if not localPlayer then
    localPlayer = Players:GetPropertyChangedSignal("LocalPlayer"):Wait()
    localPlayer = Players.LocalPlayer
end

-- Ждем пока PlayerGui будет готов
repeat task.wait() until localPlayer:FindFirstChild("PlayerGui")
print("[NovaX] PlayerGui found, creating GUI...")

-- Создаем основной GUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "NovaX_NeonGUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Enabled = true  -- 🔥 ВКЛЮЧАЕМ СРАЗУ

-- 🔹 ГАРАНТИРОВАННОЕ РАЗМЕЩЕНИЕ В PlayerGui
ScreenGui.Parent = localPlayer.PlayerGui
print("[NovaX] GUI parent set to PlayerGui")

-- 🔹 Фон с затемнением игры
local BackgroundDarkener = Instance.new("Frame")
BackgroundDarkener.Size = UDim2.new(1, 0, 1, 0)
BackgroundDarkener.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
BackgroundDarkener.BackgroundTransparency = 0.8
BackgroundDarkener.BorderSizePixel = 0
BackgroundDarkener.ZIndex = 1
BackgroundDarkener.Parent = ScreenGui

-- 🔹 Основной контейнер (ПОЛНЫЙ ЭКРАН)
local MainContainer = Instance.new("Frame")
MainContainer.Size = UDim2.new(1, 0, 1, 0)
MainContainer.BackgroundTransparency = 1
MainContainer.BorderSizePixel = 0
MainContainer.ZIndex = 2
MainContainer.Parent = ScreenGui

-- 🔹 Главный фрейм (занимает весь экран)
local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(1, 0, 1, 0)
MainFrame.BackgroundColor3 = Color3.fromRGB(5, 0, 10)
MainFrame.BackgroundTransparency = 0.05
MainFrame.BorderSizePixel = 0
MainFrame.ClipsDescendants = true
MainFrame.Parent = MainContainer

-- 🔹 Неоновое свечение по краям
local GlowEffect = Instance.new("ImageLabel")
GlowEffect.Size = UDim2.new(1, 60, 1, 60)
GlowEffect.Position = UDim2.new(0, -30, 0, -30)
GlowEffect.BackgroundTransparency = 1
GlowEffect.Image = "rbxassetid://5028857084"
GlowEffect.ImageColor3 = Color3.fromRGB(180, 0, 255)
GlowEffect.ImageTransparency = 0.7
GlowEffect.ZIndex = 0
GlowEffect.Parent = MainFrame

-- 🔹 Левая панель (Tabs) - 20% ширины
local TabsFrame = Instance.new("Frame")
TabsFrame.Size = UDim2.new(0.2, 0, 1, 0)
TabsFrame.BackgroundColor3 = Color3.fromRGB(15, 0, 25)
TabsFrame.BackgroundTransparency = 0.1
TabsFrame.BorderSizePixel = 0
TabsFrame.ZIndex = 3
TabsFrame.ClipsDescendants = true
TabsFrame.Parent = MainFrame

-- Неоновое свечение для левой панели
local LeftGlow = Instance.new("Frame")
LeftGlow.Size = UDim2.new(0.01, 0, 1, 0)
LeftGlow.Position = UDim2.new(0.99, 0, 0, 0)
LeftGlow.BackgroundColor3 = Color3.fromRGB(180, 0, 255)
LeftGlow.BackgroundTransparency = 0.5
LeftGlow.BorderSizePixel = 0
LeftGlow.ZIndex = 4
LeftGlow.Parent = TabsFrame

local TabsTitle = Instance.new("TextLabel")
TabsTitle.Size = UDim2.new(1, 0, 0.08, 0)
TabsTitle.Text = "NOVAX EDITOR"
TabsTitle.Font = Enum.Font.GothamBold
TabsTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
TabsTitle.TextSize = 24
TabsTitle.BackgroundTransparency = 1
TabsTitle.ZIndex = 4
TabsTitle.Parent = TabsFrame

-- 📄 Вкладки
local ScrollingFrame = Instance.new("ScrollingFrame")
ScrollingFrame.Size = UDim2.new(1, 0, 0.9, 0)
ScrollingFrame.Position = UDim2.new(0, 0, 0.08, 0)
ScrollingFrame.BackgroundTransparency = 1
ScrollingFrame.ScrollBarThickness = 6
ScrollingFrame.ScrollBarImageColor3 = Color3.fromRGB(180, 0, 255)
ScrollingFrame.ZIndex = 3
ScrollingFrame.Parent = TabsFrame

local UIListLayout = Instance.new("UIListLayout")
UIListLayout.Padding = UDim.new(0, 8)
UIListLayout.Parent = ScrollingFrame

-- Создаем вкладки
for i = 1, 8 do
    local Tab = Instance.new("TextButton")
    Tab.Size = UDim2.new(0.92, 0, 0, 50)
    Tab.Position = UDim2.new(0.04, 0, 0, (i-1)*60)
    Tab.BackgroundColor3 = Color3.fromRGB(25, 0, 45)
    Tab.Text = "Script " .. i
    Tab.TextColor3 = Color3.fromRGB(220, 200, 255)
    Tab.Font = Enum.Font.Gotham
    Tab.TextSize = 16
    Tab.AutoButtonColor = false
    Tab.BackgroundTransparency = 0.1
    Tab.ZIndex = 4
    Tab.Parent = ScrollingFrame
    
    -- Анимация вкладок
    Tab.MouseEnter:Connect(function()
        TweenService:Create(Tab, TweenInfo.new(0.2), {
            BackgroundColor3 = Color3.fromRGB(50, 0, 100),
            TextColor3 = Color3.fromRGB(255, 255, 255),
            Size = UDim2.new(0.95, 0, 0, 50)
        }):Play()
    end)
    
    Tab.MouseLeave:Connect(function()
        TweenService:Create(Tab, TweenInfo.new(0.2), {
            BackgroundColor3 = Color3.fromRGB(25, 0, 45),
            TextColor3 = Color3.fromRGB(220, 200, 255),
            Size = UDim2.new(0.92, 0, 0, 50)
        }):Play()
    end)
end

-- 🔸 Правая панель (Редактор кода) - 80% ширины
local CodeFrame = Instance.new("Frame")
CodeFrame.Size = UDim2.new(0.8, 0, 1, 0)
CodeFrame.Position = UDim2.new(0.2, 0, 0, 0)
CodeFrame.BackgroundColor3 = Color3.fromRGB(8, 0, 15)
CodeFrame.BackgroundTransparency = 0.05
CodeFrame.BorderSizePixel = 0
CodeFrame.ZIndex = 3
CodeFrame.Parent = MainFrame

-- Заголовок редактора
local EditorTitle = Instance.new("TextLabel")
EditorTitle.Size = UDim2.new(1, 0, 0.08, 0)
EditorTitle.Text = "CODE EDITOR"
EditorTitle.Font = Enum.Font.GothamBold
EditorTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
EditorTitle.TextSize = 24
EditorTitle.BackgroundTransparency = 1
EditorTitle.ZIndex = 4
EditorTitle.Parent = CodeFrame

-- Редактор кода
local CodeTextBox = Instance.new("TextBox")
CodeTextBox.Size = UDim2.new(0.98, 0, 0.82, 0)
CodeTextBox.Position = UDim2.new(0.01, 0, 0.08, 0)
CodeTextBox.BackgroundColor3 = Color3.fromRGB(3, 0, 6)
CodeTextBox.BackgroundTransparency = 0.2
CodeTextBox.TextColor3 = Color3.fromRGB(255, 255, 255)
CodeTextBox.Font = Enum.Font.Code
CodeTextBox.TextSize = 16
CodeTextBox.Text = [[-- NovaX Fullscreen Script Editor
-- Start coding here...

print("Welcome to NovaX Editor!")
]]
CodeTextBox.TextXAlignment = Enum.TextXAlignment.Left
CodeTextBox.TextYAlignment = Enum.TextYAlignment.Top
CodeTextBox.TextWrapped = false
CodeTextBox.MultiLine = true
CodeTextBox.ClearTextOnFocus = false
CodeTextBox.ZIndex = 4
CodeTextBox.Parent = CodeFrame

-- ⚙️ Панель управления
local ControlFrame = Instance.new("Frame")
ControlFrame.Size = UDim2.new(1, 0, 0.1, 0)
ControlFrame.Position = UDim2.new(0, 0, 0.9, 0)
ControlFrame.BackgroundColor3 = Color3.fromRGB(12, 0, 20)
ControlFrame.BackgroundTransparency = 0.1
ControlFrame.ZIndex = 5
ControlFrame.Parent = CodeFrame

-- Кнопки управления
local ExecuteBtn = Instance.new("TextButton")
ExecuteBtn.Size = UDim2.new(0.2, 0, 0.7, 0)
ExecuteBtn.Position = UDim2.new(0.02, 0, 0.15, 0)
ExecuteBtn.BackgroundColor3 = Color3.fromRGB(80, 0, 160)
ExecuteBtn.Text = "▶ EXECUTE"
ExecuteBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
ExecuteBtn.Font = Enum.Font.GothamBold
ExecuteBtn.TextSize = 16
ExecuteBtn.ZIndex = 6
ExecuteBtn.Parent = ControlFrame

local ClearBtn = Instance.new("TextButton")
ClearBtn.Size = UDim2.new(0.2, 0, 0.7, 0)
ClearBtn.Position = UDim2.new(0.24, 0, 0.15, 0)
ClearBtn.BackgroundColor3 = Color3.fromRGB(40, 0, 80)
ClearBtn.Text = "🗑️ CLEAR"
ClearBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
ClearBtn.Font = Enum.Font.GothamBold
ClearBtn.TextSize = 16
ClearBtn.ZIndex = 6
ClearBtn.Parent = ControlFrame

local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0.2, 0, 0.7, 0)
CloseBtn.Position = UDim2.new(0.78, 0, 0.15, 0)
CloseBtn.BackgroundColor3 = Color3.fromRGB(120, 0, 0)
CloseBtn.Text = "✕ CLOSE"
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.TextSize = 16
CloseBtn.ZIndex = 6
CloseBtn.Parent = ControlFrame

-- 🔧 Функционал кнопок
ExecuteBtn.MouseButton1Click:Connect(function()
    local scriptCode = CodeTextBox.Text
    print("[NovaX] Executing script...")
    print(scriptCode)
end)

ClearBtn.MouseButton1Click:Connect(function()
    CodeTextBox.Text = "-- NovaX Fullscreen Script Editor\n-- Start coding here...\n\n"
end)

-- 🎯 Функция toggle GUI
local guiVisible = false

local function toggleGUI()
    guiVisible = not guiVisible
    
    if guiVisible then
        -- Показываем GUI
        ScreenGui.Enabled = true
        BackgroundDarkener.BackgroundTransparency = 1
        MainContainer.Visible = true
        
        -- Анимация появления
        TweenService:Create(BackgroundDarkener, TweenInfo.new(0.4), {
            BackgroundTransparency = 0.8
        }):Play()
        
        -- Эффект "выплывания"
        MainFrame.Size = UDim2.new(0, 0, 0, 0)
        MainFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
        MainFrame.AnchorPoint = Vector2.new(0.5, 0.5)
        
        TweenService:Create(MainFrame, TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
            Size = UDim2.new(1, 0, 1, 0),
            Position = UDim2.new(0.5, 0, 0.5, 0)
        }):Play()
        
        print("[NovaX] GUI shown")
    else
        -- Скрываем GUI
        TweenService:Create(BackgroundDarkener, TweenInfo.new(0.3), {
            BackgroundTransparency = 1
        }):Play()
        
        TweenService:Create(MainFrame, TweenInfo.new(0.4), {
            Size = UDim2.new(0, 0, 0, 0),
            Position = UDim2.new(0.5, 0, 0.5, 0)
        }):Play()
        
        task.wait(0.4)
        ScreenGui.Enabled = false
        print("[NovaX] GUI hidden")
    end
end

-- Закрытие по кнопке
CloseBtn.MouseButton1Click:Connect(function()
    toggleGUI()
end)

-- 🔑 Hotkey для показа/скрытия (Insert)
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if not gameProcessed and input.KeyCode == Enum.KeyCode.Insert then
        toggleGUI()
    end
end)

-- ⚡ Автоматически обновляем размер ScrollingFrame
UIListLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
    ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, UIListLayout.AbsoluteContentSize.Y)
end)

-- 🔥 ГАРАНТИРОВАННЫЙ ЗАПУСК
print("[NovaX] All elements created, showing GUI...")
task.wait(1)  -- Даем время на полную инициализацию
toggleGUI()  -- Теперь точно покажем GUI

print("[NovaX] Fullscreen GUI loaded successfully! Press INSERT to toggle")
