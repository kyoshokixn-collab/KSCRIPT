
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local VirtualInputManager = game:GetService("VirtualInputManager")

local Player = Players.LocalPlayer

-- SETTINGS
local Enabled = true
local ActivityInterval = 45

local LastActivity = os.clock()
local NextActivity = os.clock() + ActivityInterval

-- REMOVE OLD GUI
local OldGui = Player.PlayerGui:FindFirstChild("KYOSH_GhoulGarden_AntiAFK")
if OldGui then
    OldGui:Destroy()
end

-- GUI
local Gui = Instance.new("ScreenGui")
Gui.Name = "KYOSH_GhoulGarden_AntiAFK"
Gui.ResetOnSpawn = false
Gui.IgnoreGuiInset = true
Gui.Parent = Player:WaitForChild("PlayerGui")

local Main = Instance.new("Frame")
Main.Size = UDim2.new(0, 310, 0, 245)
Main.Position = UDim2.new(0.5, -155, 0.5, -122)
Main.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
Main.BorderSizePixel = 0
Main.Parent = Gui

Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 12)

local Stroke = Instance.new("UIStroke", Main)
Stroke.Color = Color3.fromRGB(245, 190, 40)
Stroke.Thickness = 1.5

-- TOP BAR
local Top = Instance.new("Frame")
Top.Size = UDim2.new(1, 0, 0, 42)
Top.BackgroundColor3 = Color3.fromRGB(22, 22, 28)
Top.BorderSizePixel = 0
Top.Parent = Main

Instance.new("UICorner", Top).CornerRadius = UDim.new(0, 12)

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -100, 1, 0)
Title.Position = UDim2.new(0, 15, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "KYOSH  |  ANTI-AFK"
Title.TextColor3 = Color3.fromRGB(245, 190, 40)
Title.TextSize = 15
Title.Font = Enum.Font.GothamBold
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Top

local Minimize = Instance.new("TextButton")
Minimize.Size = UDim2.new(0, 32, 0, 28)
Minimize.Position = UDim2.new(1, -72, 0, 7)
Minimize.BackgroundColor3 = Color3.fromRGB(35, 35, 42)
Minimize.Text = "-"
Minimize.TextColor3 = Color3.new(1, 1, 1)
Minimize.TextSize = 18
Minimize.Font = Enum.Font.GothamBold
Minimize.Parent = Top

local Close = Instance.new("TextButton")
Close.Size = UDim2.new(0, 32, 0, 28)
Close.Position = UDim2.new(1, -36, 0, 7)
Close.BackgroundColor3 = Color3.fromRGB(35, 35, 42)
Close.Text = "X"
Close.TextColor3 = Color3.fromRGB(255, 100, 100)
Close.TextSize = 13
Close.Font = Enum.Font.GothamBold
Close.Parent = Top

-- LABEL HELPER
local function CreateLabel(name, text, y, right)
    local Label = Instance.new("TextLabel")
    Label.Size = UDim2.new(0, 140, 0, 25)
    Label.Position = right and UDim2.new(1, -148, 0, y)
        or UDim2.new(0, 18, 0, y)
    Label.BackgroundTransparency = 1
    Label.Text = text
    Label.TextColor3 = right
        and Color3.new(1, 1, 1)
        or Color3.fromRGB(150, 150, 160)
    Label.TextSize = 12
    Label.Font = Enum.Font.GothamBold
    Label.TextXAlignment = right
        and Enum.TextXAlignment.Right
        or Enum.TextXAlignment.Left
    Label.Parent = Main
    return Label
end

CreateLabel("StatusTitle", "STATUS", 57, false)
local Status = CreateLabel("Status", "ACTIVE", 57, true)
Status.TextColor3 = Color3.fromRGB(80, 255, 130)

CreateLabel("IdleTitle", "IDLE TIME", 89, false)
local IdleValue = CreateLabel("IdleValue", "00:00", 89, true)

CreateLabel("NextTitle", "NEXT ACTIVITY", 121, false)
local NextValue = CreateLabel("NextValue", "00:45", 121, true)
NextValue.TextColor3 = Color3.fromRGB(245, 190, 40)

CreateLabel("ThresholdTitle", "ACTIVITY INTERVAL", 153, false)
local ThresholdValue = CreateLabel("ThresholdValue", "00:45", 153, true)

-- TOGGLE
local Toggle = Instance.new("TextButton")
Toggle.Size = UDim2.new(1, -36, 0, 38)
Toggle.Position = UDim2.new(0, 18, 0, 195)
Toggle.BackgroundColor3 = Color3.fromRGB(55, 150, 80)
Toggle.Text = "ANTI-AFK  |  ON"
Toggle.TextColor3 = Color3.new(1, 1, 1)
Toggle.TextSize = 12
Toggle.Font = Enum.Font.GothamBold
Toggle.Parent = Main

Instance.new("UICorner", Toggle).CornerRadius = UDim.new(0, 8)

-- MINIMIZED BUTTON
local MiniButton = Instance.new("TextButton")
MiniButton.Size = UDim2.new(0, 55, 0, 55)
MiniButton.Position = UDim2.new(0, 20, 0.5, -27)
MiniButton.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
MiniButton.Text = "K"
MiniButton.TextColor3 = Color3.fromRGB(245, 190, 40)
MiniButton.TextSize = 20
MiniButton.Font = Enum.Font.GothamBold
MiniButton.Visible = false
MiniButton.Parent = Gui

Instance.new("UICorner", MiniButton).CornerRadius = UDim.new(0, 12)

local MiniStroke = Instance.new("UIStroke", MiniButton)
MiniStroke.Color = Color3.fromRGB(245, 190, 40)
MiniStroke.Thickness = 1.5

-- TIME FORMAT
local function FormatTime(seconds)
    seconds = math.max(0, math.floor(seconds))
    return string.format("%02d:%02d",
        math.floor(seconds / 60),
        seconds % 60
    )
end

-- STATUS UPDATE
local function UpdateStatus()
    if Enabled then
        Status.Text = "ACTIVE"
        Status.TextColor3 = Color3.fromRGB(80, 255, 130)
        Toggle.Text = "ANTI-AFK  |  ON"
        Toggle.BackgroundColor3 = Color3.fromRGB(55, 150, 80)
    else
        Status.Text = "OFF"
        Status.TextColor3 = Color3.fromRGB(255, 100, 100)
        Toggle.Text = "ANTI-AFK  |  OFF"
        Toggle.BackgroundColor3 = Color3.fromRGB(120, 50, 50)
    end
end

-- ACTIVITY
local function SendActivity()
    if not Enabled then return end

    pcall(function()
        VirtualInputManager:SendKeyEvent(
            true, Enum.KeyCode.LeftShift, false, game
        )

        task.wait(0.08)

        VirtualInputManager:SendKeyEvent(
            false, Enum.KeyCode.LeftShift, false, game
        )
    end)

    LastActivity = os.clock()
    NextActivity = LastActivity + ActivityInterval
end

-- BUTTON EVENTS
Toggle.MouseButton1Click:Connect(function()
    Enabled = not Enabled

    if Enabled then
        LastActivity = os.clock()
        NextActivity = LastActivity + ActivityInterval
    end

    UpdateStatus()
end)

Minimize.MouseButton1Click:Connect(function()
    Main.Visible = false
    MiniButton.Visible = true
end)

MiniButton.MouseButton1Click:Connect(function()
    Main.Visible = true
    MiniButton.Visible = false
end)

Close.MouseButton1Click:Connect(function()
    Gui:Destroy()
end)

-- DRAG MAIN GUI
local Dragging = false
local DragStart
local StartPosition

Top.InputBegan:Connect(function(Input)
    if Input.UserInputType == Enum.UserInputType.MouseButton1
        or Input.UserInputType == Enum.UserInputType.Touch then

        Dragging = true
        DragStart = Input.Position
        StartPosition = Main.Position

        Input.Changed:Connect(function()
            if Input.UserInputState == Enum.UserInputState.End then
                Dragging = false
            end
        end)
    end
end)

UserInputService.InputChanged:Connect(function(Input)
    if not Dragging then return end

    if Input.UserInputType ~= Enum.UserInputType.MouseMovement
        and Input.UserInputType ~= Enum.UserInputType.Touch then
        return
    end

    local Delta = Input.Position - DragStart

    Main.Position = UDim2.new(
        StartPosition.X.Scale,
        StartPosition.X.Offset + Delta.X,
        StartPosition.Y.Scale,
        StartPosition.Y.Offset + Delta.Y
    )
end)

-- DRAG MINI BUTTON
MiniButton.InputBegan:Connect(function(Input)
    if Input.UserInputType ~= Enum.UserInputType.MouseButton1
        and Input.UserInputType ~= Enum.UserInputType.Touch then
        return
    end

    local Start = Input.Position
    local Original = MiniButton.Position
    local Moving = true

    local Connection
    Connection = UserInputService.InputChanged:Connect(function(Change)
        if not Moving then return end

        if Change.UserInputType ~= Enum.UserInputType.MouseMovement
            and Change.UserInputType ~= Enum.UserInputType.Touch then
            return
        end

        local Delta = Change.Position - Start

        MiniButton.Position = UDim2.new(
            Original.X.Scale,
            Original.X.Offset + Delta.X,
            Original.Y.Scale,
            Original.Y.Offset + Delta.Y
        )
    end)

    Input.Changed:Connect(function()
        if Input.UserInputState == Enum.UserInputState.End then
            Moving = false
            if Connection then
                Connection:Disconnect()
            end
        end
    end)
end)

-- ANTI-AFK LOOP
task.spawn(function()
    while Gui.Parent do
        task.wait(0.25)

        if Enabled then
            local Now = os.clock()
            local Idle = Now - LastActivity
            local UntilActivity = math.max(0, NextActivity - Now)

            IdleValue.Text = FormatTime(Idle)
            NextValue.Text = FormatTime(UntilActivity)

            if Now >= NextActivity then
                SendActivity()
            end
        else
            IdleValue.Text = "PAUSED"
            NextValue.Text = "--:--"
        end
    end
end)

UpdateStatus()
