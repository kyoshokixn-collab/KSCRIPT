
-- KYOSH // ANTI-AFK UI
-- ON/OFF toggle for your own game's AFK system

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local Enabled = false

-- GUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "KyoshAntiAFK"
ScreenGui.ResetOnSpawn = false

pcall(function()
    ScreenGui.Parent = game:GetService("CoreGui")
end)

if not ScreenGui.Parent then
    ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
end

local Main = Instance.new("Frame")
Main.Size = UDim2.fromOffset(220, 95)
Main.Position = UDim2.new(0.5, -110, 0.15, 0)
Main.BackgroundColor3 = Color3.fromRGB(25, 25, 32)
Main.BorderSizePixel = 0
Main.Parent = ScreenGui

local Corner = Instance.new("UICorner")
Corner.CornerRadius = UDim.new(0, 10)
Corner.Parent = Main

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -20, 0, 30)
Title.Position = UDim2.fromOffset(10, 5)
Title.BackgroundTransparency = 1
Title.Text = "KYOSH // ANTI-AFK"
Title.TextColor3 = Color3.new(1, 1, 1)
Title.TextSize = 16
Title.Font = Enum.Font.GothamBold
Title.Parent = Main

local Toggle = Instance.new("TextButton")
Toggle.Size = UDim2.new(1, -20, 0, 38)
Toggle.Position = UDim2.fromOffset(10, 43)
Toggle.BackgroundColor3 = Color3.fromRGB(170, 45, 45)
Toggle.Text = "ANTI-AFK: OFF"
Toggle.TextColor3 = Color3.new(1, 1, 1)
Toggle.TextSize = 14
Toggle.Font = Enum.Font.GothamBold
Toggle.Parent = Main

local ToggleCorner = Instance.new("UICorner")
ToggleCorner.CornerRadius = UDim.new(0, 8)
ToggleCorner.Parent = Toggle

Toggle.MouseButton1Click:Connect(function()
    Enabled = not Enabled

    if Enabled then
        Toggle.Text = "ANTI-AFK: ON"
        Toggle.BackgroundColor3 = Color3.fromRGB(35, 150, 75)
    else
        Toggle.Text = "ANTI-AFK: OFF"
        Toggle.BackgroundColor3 = Color3.fromRGB(170, 45, 45)
    end
end)

print("[KYOSH] Anti-AFK UI loaded!")
