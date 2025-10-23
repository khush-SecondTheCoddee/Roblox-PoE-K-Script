-- PoE: K Script (Enhanced) by PSDBHAIOP
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local ContextActionService = game:GetService("ContextActionService")
local RunService = game:GetService("RunService")

local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

local function CreateInstance(class, props)
    local inst = Instance.new(class)
    if props then
        for k,v in pairs(props) do
            inst[k] = v
        end
    end
    return inst
end

-- Colors
local Colors = {
    MainColor = Color3.fromRGB(28, 28, 28),
    BackgroundColor = Color3.fromRGB(20, 20, 20),
    AccentColor = Color3.fromRGB(0, 170, 255),
    AccentColorDark = Color3.fromRGB(0, 120, 190),
    FontColor = Color3.fromRGB(240, 240, 240),
    RiskColor = Color3.fromRGB(255, 50, 50),
}

-- Whitelist and creator
local PREMIUM_USERS = {
    ["PSDBHAIOP"] = true,   -- Creator
    -- add other premium user names here
}
local isPremiumUser = PREMIUM_USERS[LocalPlayer.Name] or false

-- ScreenGui and Main window (responsive and centered)
local ScreenGui = CreateInstance("ScreenGui", {
    Name = "PoEKScriptGui",
    Parent = PlayerGui,
    ResetOnSpawn = false,
    ZIndexBehavior = Enum.ZIndexBehavior.Global
})

local MainFrame = CreateInstance("Frame", {
    Name = "MainFrame",
    Size = UDim2.fromScale(0.9, 0.85),
    Position = UDim2.fromScale(0.5, 0.5),
    AnchorPoint = Vector2.new(0.5, 0.5),
    BackgroundColor3 = Colors.MainColor,
    BorderSizePixel = 0,
    Parent = ScreenGui,
})
CreateInstance("UICorner", { Parent = MainFrame, CornerRadius = UDim.new(0, 10) })

-- Draggable
local dragging, dragInput, dragStart, startPos
local function updateInput(input)
    local delta = input.Position - dragStart
    MainFrame.Position = UDim2.new(
        math.clamp(startPos.X.Scale + delta.X / workspace.CurrentCamera.ViewportSize.X, 0, 1),
        startPos.X.Offset + delta.X,
        math.clamp(startPos.Y.Scale + delta.Y / workspace.CurrentCamera.ViewportSize.Y, 0, 1),
        startPos.Y.Offset + delta.Y
    )
end

MainFrame.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = MainFrame.Position

        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

MainFrame.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if input == dragInput and dragging then
        updateInput(input)
    end
end)

-- Minimize & Close buttons container
local BtnContainer = CreateInstance("Frame", {
    Size = UDim2.new(1, 0, 0, 36),
    Position = UDim2.new(0, 0, 0, 0),
    BackgroundTransparency = 1,
    Parent = MainFrame,
})

-- Minimize Button
local BtnMinimize = CreateInstance("TextButton", {
    Text = "−",
    Size = UDim2.new(0, 36, 0, 36),
    Position = UDim2.new(1, -80, 0, 0),
    BackgroundColor3 = Colors.AccentColor,
    TextColor3 = Colors.FontColor,
    Font = Enum.Font.Code,
    TextSize = 22,
    Parent = BtnContainer,
    AutoButtonColor = true,
})
CreateInstance("UICorner", { Parent = BtnMinimize, CornerRadius = UDim.new(0, 6) })

-- Close Button
local BtnClose = CreateInstance("TextButton", {
    Text = "×",
    Size = UDim2.new(0, 36, 0, 36),
    Position = UDim2.new(1, -40, 0, 0),
    BackgroundColor3 = Colors.RiskColor,
    TextColor3 = Colors.FontColor,
    Font = Enum.Font.Code,
    TextSize = 22,
    Parent = BtnContainer,
    AutoButtonColor = true,
})
CreateInstance("UICorner", { Parent = BtnClose, CornerRadius = UDim.new(0, 6) })

local minimized = false
local oldMainFrameSize = MainFrame.Size

BtnMinimize.MouseButton1Click:Connect(function()
    if minimized then
        MainFrame.Size = oldMainFrameSize
        minimized = false
    else
        oldMainFrameSize = MainFrame.Size
        MainFrame.Size = UDim2.new(MainFrame.Size.X.Scale, MainFrame.Size.X.Offset, 0, 40)
        minimized = true
    end
end)

-- Confirmation frame for Close
local ConfirmFrame = CreateInstance("Frame", {
    BackgroundColor3 = Colors.BackgroundColor,
    Size = UDim2.new(0, 300, 0, 130),
    Position = UDim2.new(0.5, -150, 0.5, -65),
    AnchorPoint = Vector2.new(0.5, 0.5),
    Visible = false,
    Parent = ScreenGui,
})
CreateInstance("UICorner", { Parent = ConfirmFrame, CornerRadius = UDim.new(0, 12) })

local ConfirmLabel = CreateInstance("TextLabel", {
    Text = "Are you sure you want to close the GUI?",
    TextColor3 = Colors.FontColor,
    Font = Enum.Font.Code,
    TextSize = 20,
    Size = UDim2.new(1, -20, 0, 50),
    Position = UDim2.new(0, 10, 0, 10),
    BackgroundTransparency = 1,
    Parent = ConfirmFrame,
})

local ConfirmYes = CreateInstance("TextButton", {
    Text = "Yes",
    Size = UDim2.new(0, 120, 0, 40),
    Position = UDim2.new(0, 30, 1, -60),
    BackgroundColor3 = Colors.RiskColor,
    TextColor3 = Colors.FontColor,
    Font = Enum.Font.Code,
    TextSize = 18,
    Parent = ConfirmFrame,
})
CreateInstance("UICorner", { Parent = ConfirmYes, CornerRadius = UDim.new(0, 8) })

local ConfirmNo = CreateInstance("TextButton", {
    Text = "No",
    Size = UDim2.new(0, 120, 0, 40),
    Position = UDim2.new(1, -150, 1, -60),
    BackgroundColor3 = Colors.AccentColor,
    TextColor3 = Colors.FontColor,
    Font = Enum.Font.Code,
    TextSize = 18,
    Parent = ConfirmFrame,
})
CreateInstance("UICorner", { Parent = ConfirmNo, CornerRadius = UDim.new(0, 8) })

BtnClose.MouseButton1Click:Connect(function()
    ConfirmFrame.Visible = true
end)

ConfirmYes.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
end)

ConfirmNo.MouseButton1Click:Connect(function()
    ConfirmFrame.Visible = false
end)

-- Left and Right bars setup (same as before)
local LeftBar = CreateInstance("Frame", {
    Name = "LeftBar",
    Size = UDim2.new(0, 140, 1, -36),
    Position = UDim2.new(0, 0, 0, 36),
    BackgroundColor3 = Colors.BackgroundColor,
    Parent = MainFrame,
})
CreateInstance("UICorner", { Parent = LeftBar, CornerRadius = UDim.new(0, 10) })

local RightContent = CreateInstance("Frame", {
    Name = "RightContent",
    Size = UDim2.new(1, -140, 1, -36),
    Position = UDim2.new(0, 140, 0, 36),
    BackgroundColor3 = Colors.BackgroundColor,
    Parent = MainFrame,
})
CreateInstance("UICorner", { Parent = RightContent, CornerRadius = UDim.new(0, 10) })

-- Tab system setup with premium gating
local TabFrames = {}
local tabButtons = {}

local tabsWithPremium = {
    CreatorPanel = true, -- Premium only
}

local tabs = {
    {Name = "Home", Text = "Home"},
    {Name = "SpawnCharacter", Text = "Spawn/Character"},
    {Name = "Actions", Text = "Actions"},
    {Name = "Jobs", Text = "Jobs & Roles"},
    {Name = "Shop", Text = "Shop"},
    {Name = "Teleport", Text = "Teleport"},
    {Name = "Settings", Text = "Settings"},
    {Name = "Stats", Text = "Statistics"},
    {Name = "Logs", Text = "Logs"},
    {Name = "Credits", Text = "Credits"},
    {Name = "Help", Text = "Help & Support"},
    {Name = "CreatorPanel", Text = "Creator Panel"}, -- Premium tab
}

local function HideAllTabs()
    for _, frame in pairs(TabFrames) do
        frame.Visible = false
    end
end

local function ShowTab(tabName)
    HideAllTabs()
    if TabFrames[tabName] then
        TabFrames[tabName].Visible = true
    end
end

local function CreateTabButton(name, text, positionY)
    local btn = CreateInstance("TextButton", {
        Name = name,
        Text = text,
        Size = UDim2.new(1, -20, 0, 40),
        Position = UDim2.new(0, 10, 0, positionY),
        BackgroundColor3 = Colors.MainColor,
        TextColor3 = Colors.FontColor,
        Font = Enum.Font.Code,
        TextSize = 18,
        Parent = LeftBar,
        AutoButtonColor = false,
        TextTransparency = 0,
        ClipsDescendants = true,
    })
    CreateInstance("UICorner", { Parent = btn, CornerRadius = UDim.new(0, 6) })

    btn.MouseButton1Click:Connect(function()
        -- Premium gating
        if tabsWithPremium[name:gsub("Btn","")] and not isPremiumUser then
            print("Access denied: Premium feature.")
            -- Optionally notify the user with a popup or notification
            ScreenGui:FindFirstChild("PremiumNotifyFrame"):TweenPosition(UDim2.new(0.5, -150, 0.5, -65), Enum.EasingDirection.InOut, Enum.EasingStyle.Quad, 0.5, true)
            return
        end

        ShowTab(name:gsub("Btn",""))
        for _, b in pairs(tabButtons) do
            b.BackgroundColor3 = Colors.MainColor
        end
        btn.BackgroundColor3 = Colors.AccentColor
    end)
    return btn
end

local posY = 10
for _, tab in ipairs(tabs) do
    -- Skip premium tabs for non-premium users in button creation
    if not (tabsWithPremium[tab.Name] and not isPremiumUser) then
        local btn = CreateTabButton(tab.Name .. "Btn", tab.Text, posY)
        tabButtons[tab.Name .. "Btn"] = btn
        posY += 45
    end
end

-- Create content frames for each tab
for _, tab in ipairs(tabs) do
    local frame = CreateInstance("ScrollingFrame", {
        Name = tab.Name .. "Frame",
        BackgroundTransparency = 0,
        BackgroundColor3 = Colors.BackgroundColor,
        Size = UDim2.new(1, 0, 1, 0),
        Position = UDim2.new(0, 0, 0, 0),
        ScrollBarThickness = 6,
        Parent = RightContent,
        CanvasSize = UDim2.new(0,0,0,0),
        BorderSizePixel = 0,
        Visible = false,
    })
    CreateInstance("UIListLayout", {Parent = frame, Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder, FillDirection = Enum.FillDirection.Vertical})
    TabFrames[tab.Name] = frame
end

-- Show first accessible tab by default
for _, tab in ipairs(tabs) do
    if not (tabsWithPremium[tab.Name] and not isPremiumUser) then
        ShowTab(tab.Name)
        if tabButtons[tab.Name .. "Btn"] then
            tabButtons[tab.Name .. "Btn"].BackgroundColor3 = Colors.AccentColor
        end
        break
    end
end

-- Premium notification popup
local PremiumNotifyFrame = CreateInstance("Frame", {
    BackgroundColor3 = Colors.BackgroundColor,
    Size = UDim2.new(0, 300, 0, 130),
    Position = UDim2.new(0.5, -150, 0.5, -65),
    AnchorPoint = Vector2.new(0.5, 0.5),
    Visible = false,
    Parent = ScreenGui,
})
CreateInstance("UICorner", { Parent = PremiumNotifyFrame, CornerRadius = UDim.new(0, 12) })

local PremiumNotifyLabel = CreateInstance("TextLabel", {
    Text = "This is a Premium Feature.
Upgrade to access.",
    TextColor3 = Colors.FontColor,
    Font = Enum.Font.Code,
    TextSize = 20,
    Size = UDim2.new(1, -20, 0, 80),
    Position = UDim2.new(0, 10, 0, 10),
    BackgroundTransparency = 1,
    TextWrapped = true,
    Parent = PremiumNotifyFrame,
})

local PremiumNotifyClose = CreateInstance("TextButton", {
    Text = "Close",
    Size = UDim2.new(0, 100, 0, 40),
    Position = UDim2.new(0.5, -50, 1, -50),
    BackgroundColor3 = Colors.AccentColor,
    TextColor3 = Colors.FontColor,
    Font = Enum.Font.Code,
    TextSize = 18,
    Parent = PremiumNotifyFrame,
})
CreateInstance("UICorner", { Parent = PremiumNotifyClose, CornerRadius = UDim.new(0, 8) })

PremiumNotifyClose.MouseButton1Click:Connect(function()
    PremiumNotifyFrame:TweenPosition(UDim2.new(1.5,0,0.5,-65), Enum.EasingDirection.InOut, Enum.EasingStyle.Quad, 0.5, true)
    task.delay(0.6, function()
        PremiumNotifyFrame.Visible = false
        PremiumNotifyFrame.Position = UDim2.new(0.5, -150, 0.5, -65)
    end)
end)

-- Add special content to CreatorPanel tab only for creator
if isPremiumUser then
    local frame = TabFrames.CreatorPanel
    local label = CreateInstance("TextLabel", {
        Text = "Creator Panel - Admin Tools",
        TextColor3 = Colors.FontColor,
        Font = Enum.Font.Code,
        TextSize = 22,
        Size = UDim2.new(1, 0, 0, 40),
        BackgroundTransparency = 1,
        Parent = frame,
    })

    local adminKickBtn = CreateInstance("TextButton", {
        Text = "Kick Player",
        Size = UDim2.new(1, 0, 0, 40),
        BackgroundColor3 = Colors.RiskColor,
        TextColor3 = Colors.FontColor,
        Font = Enum.Font.Code,
        TextSize = 18,
        Parent = frame,
    })
    CreateInstance("UICorner", { Parent = adminKickBtn, CornerRadius = UDim.new(0, 8) })

    adminKickBtn.MouseButton1Click:Connect(function()
        print("[Admin] Kick Player button clicked")
        -- Add kick player logic here securely
    end)
end

-- Toggle UI button for mobile
local ToggleButton = CreateInstance("TextButton", {
    Name = "ToggleUIButton",
    Text = "Toggle UI",
    Size = UDim2.fromScale(0.15, 0.05),
    Position = UDim2.fromScale(0.82, 0.9),
    AnchorPoint = Vector2.new(0.5, 0.5),
    BackgroundColor3 = Colors.AccentColor,
    TextColor3 = Colors.FontColor,
    Font = Enum.Font.Code,
    TextSize = 18,
    Parent = ScreenGui,
})
CreateInstance("UICorner", { Parent = ToggleButton, CornerRadius = UDim.new(0, 8) })

ToggleButton.MouseButton1Click:Connect(function()
    MainFrame.Visible = not MainFrame.Visible
end)

ContextActionService:BindAction("ToggleUI", function(_, state)
    if state == Enum.UserInputState.Begin then
        MainFrame.Visible = not MainFrame.Visible
    end
end, false, Enum.KeyCode.End)

MainFrame.Visible = true

print("PoE: K Script with Premium & Creator Panel loaded!")
