
-- LONGDZ108 V2 MOBILE
-- Roblox Studio - LocalScript

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RS = game:GetService("ReplicatedStorage")

local player = Players.LocalPlayer
local remote = RS:WaitForChild("LONGDZ108Remote")

local gui = Instance.new("ScreenGui")
gui.Name = "LONGDZ108"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local mainColor = Color3.fromRGB(0, 125, 220)
local bg = Color3.fromRGB(10, 12, 17)
local panelColor = Color3.fromRGB(23, 29, 39)

local frame = Instance.new("Frame")
frame.Size = UDim2.fromOffset(300, 270)
frame.Position = UDim2.new(0.5, -150, 0.35, 0)
frame.BackgroundColor3 = bg
frame.Parent = gui
Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 10)

local outline = Instance.new("UIStroke", frame)
outline.Color = mainColor
outline.Thickness = 1.5

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 32)
title.BackgroundTransparency = 1
title.Text = "LONGDZ108"
title.TextColor3 = mainColor
title.TextSize = 17
title.Font = Enum.Font.GothamBold
title.Parent = frame

-- MENU TRÁI
local sidebar = Instance.new("Frame")
sidebar.Position = UDim2.fromOffset(7, 39)
sidebar.Size = UDim2.fromOffset(83, 220)
sidebar.BackgroundColor3 = panelColor
sidebar.Parent = frame
Instance.new("UICorner", sidebar).CornerRadius = UDim.new(0, 7)

-- NỘI DUNG PHẢI
local content = Instance.new("Frame")
content.Position = UDim2.fromOffset(97, 39)
content.Size = UDim2.new(1, -104, 1, -46)
content.BackgroundColor3 = panelColor
content.Parent = frame
Instance.new("UICorner", content).CornerRadius = UDim.new(0, 7)

local function makeButton(parent, text, y, callback)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, -8, 0, 29)
    b.Position = UDim2.fromOffset(4, y)
    b.BackgroundColor3 = Color3.fromRGB(34, 43, 57)
    b.TextColor3 = Color3.new(1, 1, 1)
    b.Text = text
    b.TextSize = 11
    b.Font = Enum.Font.GothamMedium
    b.Parent = parent
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 5)
    b.Activated:Connect(callback)
    return b
end

local function clearContent()
    for _, v in ipairs(content:GetChildren()) do
        v:Destroy()
    end
end

-- HOME: ĐỂ TRỐNG
local function showHome()
    clearContent()
    local label = Instance.new("TextLabel")
    label.Size = UDim2.fromScale(1, 1)
    label.BackgroundTransparency = 1
    label.Text = ""
    label.Parent = content
end

-- MAIN
local speed = 16

local function showMain()
    clearContent()

    local header = Instance.new("TextLabel")
    header.Size = UDim2.new(1, 0, 0, 27)
    header.BackgroundTransparency = 1
    header.Text = "MAIN FUNCTIONS"
    header.TextColor3 = mainColor
    header.Font = Enum.Font.GothamBold
    header.TextSize = 13
    header.Parent = content

    makeButton(content, "FLY", 32, function()
        -- Chờ triển khai hệ thống Fly
    end)

    makeButton(content, "NOCLIP", 65, function()
        -- Chờ triển khai hệ thống Noclip
    end)

    makeButton(content, "SPEED +", 98, function()
        speed = math.min(100, speed + 5)
        remote:FireServer("Speed", speed)
    end)

    makeButton(content, "SPEED -", 131, function()
        speed = math.max(1, speed - 5)
        remote:FireServer("Speed", speed)
    end)

    makeButton(content, "RESET SPAWN", 164, function()
        remote:FireServer("Reset")
    end)
end

-- COLOR PICKER
local function showColors()
    clearContent()

    local header = Instance.new("TextLabel")
    header.Size = UDim2.new(1, 0, 0, 30)
    header.BackgroundTransparency = 1
    header.Text = "CHỌN MÀU"
    header.TextColor3 = mainColor
    header.Font = Enum.Font.GothamBold
    header.TextSize = 13
    header.Parent = content

    local colors = {
        Color3.fromRGB(0, 125, 220),
        Color3.fromRGB(0, 220, 150),
        Color3.fromRGB(170, 80, 255),
        Color3.fromRGB(255, 65, 80),
        Color3.fromRGB(255, 170, 0),
        Color3.fromRGB(255, 255, 255),
    }

    for i, color in ipairs(colors) do
        local b = Instance.new("TextButton")
        b.Size = UDim2.fromOffset(35, 35)
        b.Position = UDim2.fromOffset(
            10 + ((i - 1) % 4) * 43,
            45 + math.floor((i - 1) / 4) * 45
        )
        b.BackgroundColor3 = color
        b.Text = ""
        b.Parent = content
        Instance.new("UICorner", b).CornerRadius = UDim.new(1, 0)

        b.Activated:Connect(function()
            mainColor = color
            outline.Color = color
            title.TextColor3 = color
            showColors()
        end)
    end
end

makeButton(sidebar, "HOME", 5, showHome)
makeButton(sidebar, "MAIN", 39, showMain)
makeButton(sidebar, "ĐỔI MÀU", 73, showColors)

-- KÉO MENU BẰNG CẢM ỨNG
local dragging = false
local dragStart
local startPosition

title.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
    or input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPosition = frame.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and (
        input.UserInputType == Enum.UserInputType.Touch
        or input.UserInputType == Enum.UserInputType.MouseMovement
    ) then
        local delta = input.Position - dragStart
        frame.Position = UDim2.new(
            startPosition.X.Scale,
            startPosition.X.Offset + delta.X,
            startPosition.Y.Scale,
            startPosition.Y.Offset + delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
    or input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

showHome()
