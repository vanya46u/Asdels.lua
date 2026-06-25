-- === Fake Garama Trade Visual - Steal a Brainrot ===
-- Только визуальный эффект для трейдов

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local StarterGui = game:GetService("StarterGui")

print("🧂 Fake Garama Trade Visual загружен")

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

local Frame = Instance.new("Frame")
Frame.Size = UDim2.new(0, 350, 0, 250)
Frame.Position = UDim2.new(0.5, -175, 0.5, -125)
Frame.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
Frame.Parent = ScreenGui

local Corner = Instance.new("UICorner")
Corner.CornerRadius = UDim.new(0, 12)
Corner.Parent = Frame

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 50)
Title.BackgroundColor3 = Color3.fromRGB(200, 20, 20)
Title.Text = "🧂 FAKE GARAMA ДЛЯ ТРЕЙДА"
Title.TextColor3 = Color3.new(1,1,1)
Title.TextScaled = true
Title.Parent = Frame

local Amount = Instance.new("TextBox")
Amount.Size = UDim2.new(0.8, 0, 0, 40)
Amount.Position = UDim2.new(0.1, 0, 0.3, 0)
Amount.Text = "99999"
Amount.PlaceholderText = "Количество Garama"
Amount.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
Amount.TextColor3 = Color3.new(1,1,1)
Amount.Parent = Frame

local Button = Instance.new("TextButton")
Button.Size = UDim2.new(0.8, 0, 0, 50)
Button.Position = UDim2.new(0.1, 0, 0.55, 0)
Button.BackgroundColor3 = Color3.fromRGB(0, 180, 0)
Button.Text = "ПОКАЗАТЬ GARAMA В ТРЕЙДЕ"
Button.TextColor3 = Color3.new(1,1,1)
Button.TextScaled = true
Button.Parent = Frame

local Status = Instance.new("TextLabel")
Status.Size = UDim2.new(1, 0, 0, 40)
Status.Position = UDim2.new(0, 0, 0.8, 0)
Status.BackgroundTransparency = 1
Status.Text = "Нажми кнопку"
Status.TextColor3 = Color3.fromRGB(0, 255, 100)
Status.TextScaled = true
Status.Parent = Frame

local function showFake()
    local count = Amount.Text
    StarterGui:SetCore("SendNotification", {
        Title = "🧂 Garama в трейде",
        Text = "У тебя " .. count .. " Garama (фейк)",
        Duration = 8
    })
    
    StarterGui:SetCore("SendNotification", {
        Title = "Trade Offer",
        Text = "Opponent can see your " .. count .. " Garama",
        Duration = 6
    })
    
    print("ФЕЙК Garama показан: " .. count)
    Status.Text = "Показал " .. count .. " Garama"
end

Button.MouseButton1Click:Connect(showFake)

print("✅ Скрипт загружен. Нажимай кнопку перед трейдом.")
