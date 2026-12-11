
--// KYOSH | CTRL ANTI-AFK

local Players = game:GetService("Players")
local VirtualInputManager = game:GetService("VirtualInputManager")

local Player = Players.LocalPlayer

-- Remove previous GUI
pcall(function()
    local old = gethui():FindFirstChild("KYOSH_CTRL_ANTIAFK")
    if old then old:Destroy() end
end)

pcall(function()
    local old = Player.PlayerGui:FindFirstChild("KYOSH_CTRL_ANTIAFK")
    if old then old:Destroy() end
end)

-- GUI
local Gui = Instance.new("ScreenGui")
Gui.Name = "KYOSH_CTRL_ANTIAFK"
Gui.ResetOnSpawn = false
Gui.DisplayOrder = 999999
Gui.IgnoreGuiInset = true

local Success, HiddenUI = pcall(function()
    return gethui()
end)

if Success and HiddenUI then
    Gui.Parent = HiddenUI
else
    Gui.Parent = Player:WaitForChild("PlayerGui")
end

-- Settings
local Enabled = true
local Interval = 45
local Remaining = Interval
local Minimized = false
local Running = true

-- Main Frame
local Main = Instance.new("Frame")
Main.Size = UDim2.fromOffset(290, 190)
Main.Position = UDim2.new(0.5, -145, 0.5, -95)
Main.BackgroundColor3 = Color3.fromRGB(17, 17, 23)
Main.BorderSizePixel = 0
Main.Parent = Gui

Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 12)

local Stroke = Instance.new("UIStroke")
Stroke.Color = Color3.fromRGB(245, 190, 40)
Stroke.Thickness = 1.5
Stroke.Parent = Main

-- Title
local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -85, 0, 40)
Title.Position = UDim2.fromOffset(12, 3)
Title.BackgroundTransparency = 1
Title.Text = "KYOSH | CTRL ANTI-AFK"
Title.TextColor3 = Color3.fromRGB(245, 190, 40)
Title.TextSize = 15
Title.Font = Enum.Font.GothamBold
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Main

-- Minimize Button
local Minimize = Instance.new("TextButton")
Minimize.Size = UDim2.fromOffset(30, 27)
Minimize.Position = UDim2.new(1, -70, 0, 8)
Minimize.BackgroundColor3 = Color3.fromRGB(45, 45, 55)
Minimize.Text = "-"
Minimize.TextColor3 = Color3.new(1,1,1)
Minimize.TextSize = 20
Minimize.Font = Enum.Font.GothamBold
Minimize.Parent = Main

Instance.new("UICorner", Minimize).CornerRadius = UDim.new(0, 6)

-- Close Button
local Close = Instance.new("TextButton")
Close.Size = UDim2.fromOffset(30, 27)
Close.Position = UDim2.new(1, -35, 0, 8)
Close.BackgroundColor3 = Color3.fromRGB(170, 45, 45)
Close.Text = "X"
Close.TextColor3 = Color3.new(1,1,1)
Close.TextSize = 14
Close.Font = Enum.Font.GothamBold
Close.Parent = Main

Instance.new("UICorner", Close).CornerRadius = UDim.new(0, 6)

-- Status
local Status = Instance.new("TextLabel")
Status.Size = UDim2.new(1, -24, 0, 30)
Status.Position = UDim2.fromOffset(12, 55)
Status.BackgroundTransparency = 1
Status.Text = "STATUS: ACTIVE"
Status.TextColor3 = Color3.fromRGB(70, 220, 120)
Status.TextSize = 14
Status.Font = Enum.Font.GothamBold
Status.TextXAlignment = Enum.TextXAlignment.Left
Status.Parent = Main

-- Countdown
local Timer = Instance.new("TextLabel")
Timer.Size = UDim2.new(1, -24, 0, 35)
Timer.Position = UDim2.fromOffset(12, 88)
Timer.BackgroundTransparency = 1
Timer.Text = "Next CTRL: 45s"
Timer.TextColor3 = Color3.fromRGB(230, 230, 230)
Timer.TextSize = 17
Timer.Font = Enum.Font.GothamBold
Timer.TextXAlignment = Enum.TextXAlignment.Left
Timer.Parent = Main

-- Toggle
local Toggle = Instance.new("TextButton")
Toggle.Size = UDim2.new(1, -24, 0, 38)
Toggle.Position = UDim2.fromOffset(12, 137)
Toggle.BackgroundColor3 = Color3.fromRGB(35, 145, 80)
Toggle.Text = "ANTI-AFK: ON"
Toggle.TextColor3 = Color3.new(1,1,1)
Toggle.TextSize = 14
Toggle.Font = Enum.Font.GothamBold
Toggle.Parent = Main

Instance.new("UICorner", Toggle).CornerRadius = UDim.new(0, 8)

-- Floating K Button
local MiniButton = Instance.new("TextButton")
MiniButton.Size = UDim2.fromOffset(48, 48)
MiniButton.Position = UDim2.new(0, 20, 0.5, -24)
MiniButton.BackgroundColor3 = Color3.fromRGB(20, 20, 27)
MiniButton.Text = "K"
MiniButton.TextColor3 = Color3.fromRGB(245, 190, 40)
MiniButton.TextSize = 22
MiniButton.Font = Enum.Font.GothamBold
MiniButton.Visible = false
MiniButton.Parent = Gui

Instance.new("UICorner", MiniButton).CornerRadius = UDim.new(1, 0)

local MiniStroke = Instance.new("UIStroke")
MiniStroke.Color = Color3.fromRGB(245, 190, 40)
MiniStroke.Thickness = 2
MiniStroke.Parent = MiniButton

-- Update Status
local function UpdateStatus()
    if Enabled then
        Status.Text = "STATUS: ACTIVE"
        Status.TextColor3 = Color3.fromRGB(70, 220, 120)
        Toggle.Text = "ANTI-AFK: ON"
        Toggle.BackgroundColor3 = Color3.fromRGB(35, 145, 80)
    else
        Status.Text = "STATUS: DISABLED"
        Status.TextColor3 = Color3.fromRGB(230, 80, 80)
        Toggle.Text = "ANTI-AFK: OFF"
        Toggle.BackgroundColor3 = Color3.fromRGB(150, 45, 45)
        Timer.Text = "Anti-AFK is OFF"
    end
end

-- Toggle
Toggle.MouseButton1Click:Connect(function()
    Enabled = not Enabled
    Remaining = Interval
    UpdateStatus()
end)

-- Minimize
Minimize.MouseButton1Click:Connect(function()
    Main.Visible = false
    MiniButton.Visible = true
end)

-- Reopen
MiniButton.MouseButton1Click:Connect(function()
    Main.Visible = true
    MiniButton.Visible = false
end)

-- Close
Close.MouseButton1Click:Connect(function()
    Running = false
    Gui:Destroy()
end)

-- Drag GUI
local UserInputService = game:GetService("UserInputService")

local function MakeDraggable(Object)
    local Dragging = false
    local DragStart
    local StartPosition

    Object.InputBegan:Connect(function(Input)
        if Input.UserInputType == Enum.UserInputType.MouseButton1
        or Input.UserInputType == Enum.UserInputType.Touch then
            Dragging = true
            DragStart = Input.Position
            StartPosition = Object.Position
        end
    end)

    UserInputService.InputChanged:Connect(function(Input)
        if Dragging and (
            Input.UserInputType == Enum.UserInputType.MouseMovement
            or Input.UserInputType == Enum.UserInputType.Touch
        ) then
            local Delta = Input.Position - DragStart
            Object.Position = UDim2.new(
                StartPosition.X.Scale,
                StartPosition.X.Offset + Delta.X,
                StartPosition.Y.Scale,
                StartPosition.Y.Offset + Delta.Y
            )
        end
    end)

    UserInputService.InputEnded:Connect(function(Input)
        if Input.UserInputType == Enum.UserInputType.MouseButton1
        or Input.UserInputType == Enum.UserInputType.Touch then
            Dragging = false
        end
    end)
end

MakeDraggable(Main)
MakeDraggable(MiniButton)

UpdateStatus()

-- Anti-AFK Loop
task.spawn(function()
    while Running and Gui.Parent do
        task.wait(1)

        if Enabled then
            Remaining -= 1

            if Remaining <= 0 then
                pcall(function()
                    VirtualInputManager:SendKeyEvent(
                        true,
                        Enum.KeyCode.LeftControl,
                        false,
                        game
                    )

                    task.wait(0.1)

                    VirtualInputManager:SendKeyEvent(
                        false,
                        Enum.KeyCode.LeftControl,
                        false,
                        game
                    )
                end)

                Remaining = Interval
            end

            Timer.Text = "Next CTRL: " .. Remaining .. "s"
        end
    end
end)
