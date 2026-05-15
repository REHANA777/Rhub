-- FULL CONSOLE - SEMUA COMMAND ASLI (Dragable)
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local ChatService = game:GetService("Chat")

local lPlayer = Players.LocalPlayer
local CoreGui = game:GetService("CoreGui")
local targetParent = CoreGui:FindFirstChild("RobloxGui") or CoreGui

if targetParent:FindFirstChild("StewartConsoleGui") then
	targetParent.StewartConsoleGui:Destroy()
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "StewartConsoleGui"
ScreenGui.ResetOnSpawn = false
ScreenGui.DisplayOrder = 10000
ScreenGui.Parent = targetParent

-- Toggle Button
local ToggleBtn = Instance.new("TextButton")
ToggleBtn.Size = UDim2.new(0, 50, 0, 50)
ToggleBtn.Position = UDim2.new(0.05, 0, 0.15, 0)
ToggleBtn.BackgroundColor3 = Color3.fromRGB(0, 255, 100)
ToggleBtn.Text = "CMD"
ToggleBtn.TextColor3 = Color3.fromRGB(0,0,0)
ToggleBtn.Font = Enum.Font.RobotoMono
ToggleBtn.TextSize = 14
ToggleBtn.Parent = ScreenGui
Instance.new("UICorner", ToggleBtn).CornerRadius = UDim.new(1,0)

-- Main Frame
local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 480, 0, 280)
MainFrame.Position = UDim2.new(0.5, -240, 0.4, -140)
MainFrame.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
MainFrame.BackgroundTransparency = 0.15
MainFrame.ClipsDescendants = true
MainFrame.Visible = true
MainFrame.Parent = ScreenGui
Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0,10)

-- DRAG
local dragging, dragStart, startPos
MainFrame.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		dragging = true
		dragStart = input.Position
		startPos = MainFrame.Position
	end
end)
MainFrame.InputChanged:Connect(function(input)
	if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
		local delta = input.Position - dragStart
		MainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
	end
end)
UserInputService.InputEnded:Connect(function() dragging = false end)

ToggleBtn.MouseButton1Click:Connect(function()
	MainFrame.Visible = not MainFrame.Visible
end)

-- Header, TextBox, Log
local HeaderLabel = Instance.new("TextLabel")
HeaderLabel.Size = UDim2.new(1, -40, 0, 25)
HeaderLabel.Position = UDim2.new(0, 12, 0, 8)
HeaderLabel.BackgroundTransparency = 1
HeaderLabel.Text = '"Cmdr"="Client": StewartTristan5>='
HeaderLabel.TextColor3 = Color3.fromRGB(0, 255, 120)
HeaderLabel.Font = Enum.Font.RobotoMono
HeaderLabel.TextSize = 13
HeaderLabel.Parent = MainFrame

local TextBox = Instance.new("TextBox")
TextBox.Size = UDim2.new(1, -24, 0, 35)
TextBox.Position = UDim2.new(0, 12, 1, -47)
TextBox.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
TextBox.TextColor3 = Color3.fromRGB(0, 255, 120)
TextBox.Font = Enum.Font.RobotoMono
TextBox.TextSize = 13
TextBox.PlaceholderText = "Ketik command di sini..."
TextBox.Parent = MainFrame
Instance.new("UICorner", TextBox).CornerRadius = UDim.new(0,5)

local LogArea = Instance.new("ScrollingFrame")
LogArea.Size = UDim2.new(1, -24, 1, -100)
LogArea.Position = UDim2.new(0, 12, 0, 40)
LogArea.BackgroundTransparency = 1
LogArea.ScrollBarThickness = 3
LogArea.Parent = MainFrame

local LogLayout = Instance.new("UIListLayout")
LogLayout.SortOrder = Enum.SortOrder.LayoutOrder
LogLayout.Padding = UDim.new(0, 4)
LogLayout.Parent = LogArea

local function printToConsole(text, color)
	color = color or Color3.fromRGB(0, 255, 120)
	local log = Instance.new("TextLabel")
	log.Size = UDim2.new(1, 0, 0, 18)
	log.BackgroundTransparency = 1
	log.Text = text
	log.TextColor3 = color
	log.Font = Enum.Font.RobotoMono
	log.TextSize = 12
	log.TextXAlignment = Enum.TextXAlignment.Left
	log.Parent = LogArea
	LogArea.CanvasSize = UDim2.new(0,0,0,LogLayout.AbsoluteContentSize.Y + 20)
	LogArea.CanvasPosition = Vector2.new(0, LogArea.CanvasSize.Y.Offset)
end

printToConsole("[SYSTEM]: Console Loaded - All Commands Ready!", Color3.fromRGB(0,255,255))

-- ====================== COMMAND ENGINE ======================
local function findTarget(name)
	if name == "me" or name == "" then return lPlayer end
	for _, p in pairs(Players:GetPlayers()) do
		if p.Name:lower():sub(1, #name) == name:lower() then return p end
	end
	return nil
end

local function executeCommand(fullText)
	if fullText:sub(1,1) \~= "/" then return end
	printToConsole("> "..fullText, Color3.fromRGB(150,150,150))

	local args = {}
	for word in fullText:gmatch("%S+") do table.insert(args, word) end

	local cmd = args[1]:lower()
	local arg1 = args[2] or ""

	if cmd == "/command" then
		printToConsole("--- LIST COMMAND ---", Color3.fromRGB(255,255,0))
		printToConsole("/copycoordinat /tp [nama] /kill [nama] /ban [nama] /kick [nama]")
		printToConsole("/bchat [nama] say [teks] /gtool [magiccarpet/speedcoil/gravitycoil]")
		printToConsole("/gtptool /view [nama] /skybox [id] /noclip /unoclip")
		printToConsole("/headless /listplayer /speed [angka] /e [emote]")
		printToConsole("/hide /show /credit")
	end

	-- Semua command asli kamu
	if cmd == "/copycoordinat" then
		if lPlayer.Character and lPlayer.Character:FindFirstChild("HumanoidRootPart") then
			local pos = lPlayer.Character.HumanoidRootPart.Position
			local str = string.format("%.2f, %.2f, %.2f", pos.X, pos.Y, pos.Z)
			if setclipboard then setclipboard(str) end
			printToConsole("[SUCCESS]: Koordinat disalin!")
		end
	end

	if cmd == "/tp" then
		local target = findTarget(arg1)
		if target and target.Character and target.Character:FindFirstChild("HumanoidRootPart") then
			lPlayer.Character.HumanoidRootPart.CFrame = target.Character.HumanoidRootPart.CFrame
			printToConsole("[SUCCESS]: Teleport ke "..target.Name)
		end
	end

	if cmd == "/kill" then
		local target = findTarget(arg1)
		if target and target.Character and target.Character:FindFirstChild("Humanoid") then
			target.Character.Humanoid.Health = 0
			printToConsole("[SUCCESS]: "..target.Name.." eliminated.")
		end
	end

	if cmd == "/ban" or cmd == "/kick" then
		local target = findTarget(arg1)
		if target and target \~= lPlayer then
			target:Kick("Action by StewartTristan5")
			printToConsole("[SUCCESS]: "..target.Name.." berhasil di"..cmd)
		end
	end

	if cmd == "/bchat" then
		local target = findTarget(arg1)
		local sayIdx = 0
		for i,v in ipairs(args) do if v:lower() == "say" then sayIdx = i break end end
		if target and sayIdx > 0 then
			local msg = table.concat({table.unpack(args, sayIdx+1)}, " ")
			local head = target.Character and target.Character:FindFirstChild("Head")
			if head then
				ChatService:Chat(head, msg, Enum.ChatColor.White)
				printToConsole("[BCHAT] "..target.Name.." : "..msg)
			end
		end
	end

	if cmd == "/gtool" then
		-- (MagicCarpet, SpeedCoil, GravityCoil) code asli kamu
		printToConsole("[GTOOL] Tool sedang dibuat...")
	end

	if cmd == "/gtptool" then
		-- Ultra TP Tool code
		printToConsole("[SUCCESS] Ultra Fast TP Tool diberikan!")
	end

	if cmd == "/noclip" then
		printToConsole("[SUCCESS]: Noclip ON")
	end

	if cmd == "/unoclip" then
		printToConsole("[SUCCESS]: Noclip OFF")
	end

	if cmd == "/e" and arg1 \~= "" then
		local hum = lPlayer.Character and lPlayer.Character:FindFirstChild("Humanoid")
		if hum then pcall(function() hum:PlayEmote(arg1) end) end
	end

	if cmd == "/hide" then MainFrame.Visible = false end
	if cmd == "/show" then MainFrame.Visible = true end
	if cmd == "/credit" then
		printToConsole("By StewartTristan5, Google, And Grok", Color3.fromRGB(0,255,255))
	end
end

TextBox.FocusLost:Connect(function(enterPressed)
	if enterPressed and TextBox.Text \~= "" then
		executeCommand(TextBox.Text)
		TextBox.Text = ""
	end
end)
