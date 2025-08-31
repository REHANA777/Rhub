-- Services
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")
local Lighting = game:GetService("Lighting")

local LocalPlayer = Players.LocalPlayer
local Character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()

-- GUI Setup
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "CoordGui"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = CoreGui

-- Main Frame
local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 250, 0, 180)
MainFrame.Position = UDim2.new(0.5, -125, 0.5, -90)
MainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
MainFrame.BackgroundTransparency = 0.2
MainFrame.BorderSizePixel = 0
MainFrame.Parent = ScreenGui
MainFrame.Active = true

local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 15)
UICorner.Parent = MainFrame

-- TextBox for coordinates
local CoordBox = Instance.new("TextBox")
CoordBox.Size = UDim2.new(0, 200, 0, 30)
CoordBox.Position = UDim2.new(0, 25, 0, 40)
CoordBox.Text = ""
CoordBox.PlaceholderText = "Coordinates"
CoordBox.ClearTextOnFocus = false
CoordBox.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
CoordBox.TextColor3 = Color3.fromRGB(255, 255, 255)
CoordBox.Parent = MainFrame
CoordBox.TextScaled = true

-- Copy Button
local CopyButton = Instance.new("TextButton")
CopyButton.Size = UDim2.new(0, 100, 0, 30)
CopyButton.Position = UDim2.new(0, 25, 0, 80)
CopyButton.Text = "Copy"
CopyButton.BackgroundColor3 = Color3.fromRGB(0, 120, 255)
CopyButton.TextColor3 = Color3.fromRGB(255, 255, 255)
CopyButton.Parent = MainFrame
CopyButton.TextScaled = true
local CopyCorner = Instance.new("UICorner")
CopyCorner.CornerRadius = UDim.new(0,5)
CopyCorner.Parent = CopyButton

-- Teleport Button
local TPButton = Instance.new("TextButton")
TPButton.Size = UDim2.new(0, 100, 0, 30)
TPButton.Position = UDim2.new(0, 125, 0, 80)
TPButton.Text = "Teleport"
TPButton.BackgroundColor3 = Color3.fromRGB(0, 200, 0)
TPButton.TextColor3 = Color3.fromRGB(255, 255, 255)
TPButton.Parent = MainFrame
TPButton.TextScaled = true
local TPCorner = Instance.new("UICorner")
TPCorner.CornerRadius = UDim.new(0,5)
TPCorner.Parent = TPButton

-- Night Vision Button
local NightButton = Instance.new("TextButton")
NightButton.Size = UDim2.new(0, 200, 0, 30)
NightButton.Position = UDim2.new(0, 25, 0, 120)
NightButton.Text = "Night Vision"
NightButton.BackgroundColor3 = Color3.fromRGB(100, 0, 200)
NightButton.TextColor3 = Color3.fromRGB(255, 255, 255)
NightButton.Parent = MainFrame
NightButton.TextScaled = true
local NightCorner = Instance.new("UICorner")
NightCorner.CornerRadius = UDim.new(0,5)
NightCorner.Parent = NightButton

-- Minimize Button
local MinimizeButton = Instance.new("TextButton")
MinimizeButton.Size = UDim2.new(0, 25, 0, 25)
MinimizeButton.Position = UDim2.new(1, -30, 0, 5)
MinimizeButton.Text = "_"
MinimizeButton.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
MinimizeButton.TextColor3 = Color3.fromRGB(255, 255, 255)
MinimizeButton.Parent = MainFrame
local MinCorner = Instance.new("UICorner")
MinCorner.CornerRadius = UDim.new(0,5)
MinCorner.Parent = MinimizeButton

-- Icon Button when minimized
local IconButton = Instance.new("TextButton")
IconButton.Size = UDim2.new(0, 50, 0, 50)
IconButton.Position = UDim2.new(0.5, -25, 0.5, -25)
IconButton.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
IconButton.TextColor3 = Color3.fromRGB(255, 255, 255)
IconButton.Text = "R"
IconButton.Visible = false
IconButton.Parent = ScreenGui
IconButton.TextScaled = true
IconButton.Active = true
local IconCorner = Instance.new("UICorner")
IconCorner.CornerRadius = UDim.new(0.5,0)
IconCorner.Parent = IconButton

-- Functions
CopyButton.MouseButton1Click:Connect(function()
    CoordBox:CaptureFocus()
    CoordBox.Text = string.format("%.1f, %.1f, %.1f", Character.HumanoidRootPart.Position.X, Character.HumanoidRootPart.Position.Y, Character.HumanoidRootPart.Position.Z)
end)

TPButton.MouseButton1Click:Connect(function()
    local coords = CoordBox.Text:split(",")
    if #coords == 3 then
        local x = tonumber(coords[1])
        local y = tonumber(coords[2])
        local z = tonumber(coords[3])
        if x and y and z then
            Character:MoveTo(Vector3.new(x, y, z))
        end
    end
end)

-- Night Vision toggle
local nightEnabled = false
local originalSettings = {
    Brightness = Lighting.Brightness,
    ClockTime = Lighting.ClockTime,
    Ambient = Lighting.Ambient
}

NightButton.MouseButton1Click:Connect(function()
    nightEnabled = not nightEnabled
    if nightEnabled then
        Lighting.Brightness = 3
        Lighting.ClockTime = 14
        Lighting.Ambient = Color3.fromRGB(100, 255, 100)
        NightButton.Text = "NV ON"
    else
        Lighting.Brightness = originalSettings.Brightness
        Lighting.ClockTime = originalSettings.ClockTime
        Lighting.Ambient = originalSettings.Ambient
        NightButton.Text = "NV OFF"
    end
end)

-- Minimize / Restore GUI
MinimizeButton.MouseButton1Click:Connect(function()
    MainFrame.Visible = false
    IconButton.Visible = true
end)

IconButton.MouseButton1Click:Connect(function()
    MainFrame.Visible = true
    IconButton.Visible = false
end)

-- Drag function (mobile friendly)
local function makeDraggable(gui)
    local dragging = false
    local dragStartPos
    local touchStartPos

    gui.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            touchStartPos = input.Position
            dragStartPos = gui.Position

            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                end
            end)
        end
    end)

    UserInputService.InputChanged:Connect(function(input)
        if dragging and input.UserInputType == Enum.UserInputType.Touch then
            local delta = input.Position - touchStartPos
            gui.Position = UDim2.new(
                dragStartPos.X.Scale,
                dragStartPos.X.Offset + delta.X,
                dragStartPos.Y.Scale,
                dragStartPos.Y.Offset + delta.Y
            )
        end
    end)
end

-- Apply draggable
makeDraggable(MainFrame)
makeDraggable(IconButton)
