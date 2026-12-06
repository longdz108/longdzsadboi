
-- LONGDZ SADBOI BETA
-- LocalScript
-- Mobile + PC
-- GUI / ESP / FLY / WALK SPEED / NOCLIP

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local Player = Players.LocalPlayer
local Camera = workspace.CurrentCamera

local Config = {
    Theme = Color3.fromRGB(0,145,255),
    Fly = false,
    Noclip = false,
    Water = false,
    ESPPlayer = false,
    ESPMonster = false,
    ESPFruit = false,
    FlySpeed = 50,
    WalkSpeed = 16
}

local Gui = Instance.new("ScreenGui")
Gui.Name = "LONGDZ SADBOI BETA"
Gui.ResetOnSpawn = false
Gui.Parent = Player:WaitForChild("PlayerGui")

local Main = Instance.new("Frame")
Main.Name = "Main"
Main.Size = UDim2.fromOffset(320,390)
Main.Position = UDim2.new(.5,-160,.5,-195)
Main.BackgroundColor3 = Color3.fromRGB(7,10,17)
Main.BorderSizePixel = 0
Main.Parent = Gui
Instance.new("UICorner",Main).CornerRadius = UDim.new(0,12)

local Border = Instance.new("UIStroke",Main)
Border.Color = Config.Theme
Border.Thickness = 2

local Header = Instance.new("Frame")
Header.Size = UDim2.new(1,0,0,42)
Header.BackgroundColor3 = Color3.fromRGB(5,20,35)
Header.Parent = Main

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1,-90,1,0)
Title.Position = UDim2.fromOffset(10,0)
Title.BackgroundTransparency = 1
Title.Text = "LONGDZ SADBOI BETA"
Title.TextColor3 = Config.Theme
Title.Font = Enum.Font.GothamBold
Title.TextSize = 14
Title.Parent = Header

local Hide = Instance.new("TextButton")
Hide.Size = UDim2.fromOffset(35,30)
Hide.Position = UDim2.new(1,-42,0,6)
Hide.Text = "—"
Hide.TextColor3 = Config.Theme
Hide.BackgroundColor3 = Color3.fromRGB(15,35,55)
Hide.Parent = Header

local Mini = Instance.new("TextButton")
Mini.Name = "LONGDZ_FLOAT"
Mini.Size = UDim2.fromOffset(55,55)
Mini.Position = UDim2.new(1,-75,.45,0)
Mini.Text = "LONG"
Mini.TextColor3 = Config.Theme
Mini.BackgroundColor3 = Color3.fromRGB(5,20,35)
Mini.Visible = false
Mini.Parent = Gui
Instance.new("UICorner",Mini).CornerRadius = UDim.new(1,0)
Instance.new("UIStroke",Mini).Color = Config.Theme

Hide.Activated:Connect(function()
    Main.Visible = false
    Mini.Visible = true
end)

Mini.Activated:Connect(function()
    Main.Visible = true
    Mini.Visible = false
end)

-- DRAG HEADER
do
    local dragging = false
    local dragStart, startPos

    Header.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch
        or input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = true
            dragStart = input.Position
            startPos = Main.Position
        end
    end)

    UIS.InputChanged:Connect(function(input)
        if dragging and (
            input.UserInputType == Enum.UserInputType.Touch
            or input.UserInputType == Enum.UserInputType.MouseMovement
        ) then
            local delta = input.Position-dragStart
            Main.Position = UDim2.new(
                startPos.X.Scale,startPos.X.Offset+delta.X,
                startPos.Y.Scale,startPos.Y.Offset+delta.Y
            )
        end
    end)

    UIS.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch
        or input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = false
        end
    end)
end

-- RESPONSIVE
local function Resize()
    local v = Camera.ViewportSize
    local w = math.min(320,v.X-20)
    local h = math.min(390,v.Y-50)
    Main.Size = UDim2.fromOffset(w,h)
    Main.Position = UDim2.new(.5,-w/2,.5,-h/2)
end

Resize()
Camera:GetPropertyChangedSignal("ViewportSize"):Connect(Resize)

local Tabs = Instance.new("Frame")
Tabs.Position = UDim2.fromOffset(5,47)
Tabs.Size = UDim2.new(1,-10,0,34)
Tabs.BackgroundTransparency = 1
Tabs.Parent = Main

local TabLayout = Instance.new("UIListLayout",Tabs)
TabLayout.FillDirection = Enum.FillDirection.Horizontal
TabLayout.Padding = UDim.new(0,4)

local Content = Instance.new("ScrollingFrame")
Content.Position = UDim2.fromOffset(8,88)
Content.Size = UDim2.new(1,-16,1,-96)
Content.BackgroundTransparency = 1
Content.ScrollBarThickness = 3
Content.Parent = Main

local Layout = Instance.new("UIListLayout",Content)
Layout.Padding = UDim.new(0,7)

Layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
    Content.CanvasSize = UDim2.new(0,0,0,Layout.AbsoluteContentSize.Y+10)
end)

local function Clear()
    for _,v in ipairs(Content:GetChildren()) do
        if v:IsA("TextButton") or v:IsA("TextLabel") then
            v:Destroy()
        end
    end
end

local function Button(name,callback)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1,-5,0,40)
    b.BackgroundColor3 = Color3.fromRGB(15,23,35)
    b.TextColor3 = Color3.fromRGB(235,245,255)
    b.Text = name
    b.TextSize = 13
    b.Font = Enum.Font.GothamSemibold
    b.Parent = Content
    Instance.new("UICorner",b).CornerRadius = UDim.new(0,7)
    local s = Instance.new("UIStroke",b)
    s.Color = Config.Theme
    s.Transparency = .5
    b.Activated:Connect(callback)
    return b
end

local function Label(name)
    local l = Instance.new("TextLabel")
    l.Size = UDim2.new(1,-5,0,27)
    l.BackgroundTransparency = 1
    l.Text = name
    l.TextColor3 = Config.Theme
    l.Font = Enum.Font.GothamBold
    l.TextSize = 13
    l.Parent = Content
end

-- FLY
local FlyVelocity,FlyGyro
local FlyUp,FlyDown = false,false

local function SetFly(value)
    Config.Fly = value
    local char = Player.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if not root then return end

    if value then
        FlyVelocity = Instance.new("BodyVelocity")
        FlyVelocity.MaxForce = Vector3.new(1e6,1e6,1e6)
        FlyVelocity.Parent = root

        FlyGyro = Instance.new("BodyGyro")
        FlyGyro.MaxTorque = Vector3.new(1e6,1e6,1e6)
        FlyGyro.P = 9000
        FlyGyro.Parent = root
    else
        if FlyVelocity then FlyVelocity:Destroy() end
        if FlyGyro then FlyGyro:Destroy() end
    end
end

RunService.RenderStepped:Connect(function()
    if not Config.Fly or not FlyVelocity then return end
    local char = Player.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if not hum then return end

    local dir = hum.MoveDirection
    if FlyUp then dir += Vector3.yAxis end
    if FlyDown then dir -= Vector3.yAxis end

    FlyVelocity.Velocity = dir*Config.FlySpeed
    FlyGyro.CFrame = Camera.CFrame
end)

-- VERTICAL BUTTONS
local function VerticalButton(name,pos)
    local b = Instance.new("TextButton")
    b.Size = UDim2.fromOffset(48,48)
    b.Position = pos
    b.BackgroundColor3 = Color3.fromRGB(5,25,45)
    b.TextColor3 = Config.Theme
    b.Text = name
    b.Parent = Gui
    Instance.new("UICorner",b).CornerRadius = UDim.new(1,0)

    b.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.Touch
        or i.UserInputType == Enum.UserInputType.MouseButton1 then
            if name == "UP" then FlyUp = true else FlyDown = true end
        end
    end)

    b.InputEnded:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.Touch
        or i.UserInputType == Enum.UserInputType.MouseButton1 then
            if name == "UP" then FlyUp = false else FlyDown = false end
        end
    end)
end

VerticalButton("UP",UDim2.new(1,-65,.55,-55))
VerticalButton("DOWN",UDim2.new(1,-65,.55,5))

-- WALK SPEED
local function ApplyWalkSpeed()
    local hum = Player.Character and Player.Character:FindFirstChildOfClass("Humanoid")
    if hum then hum.WalkSpeed = Config.WalkSpeed end
end

-- NOCLIP
RunService.Stepped:Connect(function()
    if not Config.Noclip then return end
    local char = Player.Character
    if not char then return end
    for _,p in ipairs(char:GetDescendants()) do
        if p:IsA("BasePart") then p.CanCollide = false end
    end
end)

-- ESP
local ESPObjects = {}

local function ClearESP()
    for _,v in ipairs(ESPObjects) do
        if v and v.Parent then v:Destroy() end
    end
    table.clear(ESPObjects)
end

local function AddESP(model,kind)
    if not model:IsA("Model") then return end
    local part = model:FindFirstChild("Head") or model:FindFirstChild("HumanoidRootPart")
    if not part then return end

    local hum = model:FindFirstChildOfClass("Humanoid")
    local tag = Instance.new("BillboardGui")
    tag.Adornee = part
    tag.Size = UDim2.fromOffset(190,55)
    tag.StudsOffset = Vector3.new(0,3,0)
    tag.AlwaysOnTop = true
    tag.Parent = Gui

    local text = Instance.new("TextLabel")
    text.Size = UDim2.fromScale(1,1)
    text.BackgroundTransparency = 1
    text.TextColor3 = Config.Theme
    text.TextStrokeTransparency = 0
    text.TextSize = 12
    text.Font = Enum.Font.GothamBold
    text.Parent = tag

    local function Update()
        if not tag.Parent then return end
        local root = Player.Character and Player.Character:FindFirstChild("HumanoidRootPart")
        local distance = root and math.floor((root.Position-part.Position).Magnitude) or 0
        local hp = hum and math.floor(hum.Health) or 0
        local max = hum and math.floor(hum.MaxHealth) or 0
        local energy = model:GetAttribute("Energy")
        text.Text = kind.." | "..model.Name..
            "\nHP: "..hp.."/"..max..
            (energy and " | EN: "..tostring(energy) or "")..
            " | "..distance.."m"
    end

    Update()
    table.insert(ESPObjects,tag)
    table.insert(Connections,RunService.Heartbeat:Connect(Update))
end

local function RefreshESP()
    ClearESP()

    if Config.ESPPlayer then
        for _,p in ipairs(Players:GetPlayers()) do
            if p ~= Player and p.Character then AddESP(p.Character,"PLAYER") end
        end
    end

    if Config.ESPMonster then
        local folder = workspace:FindFirstChild("Enemies")
        if folder then
            for _,m in ipairs(folder:GetChildren()) do AddESP(m,"MONSTER/BOSS") end
        end
    end

    if Config.ESPFruit then
        local folder = workspace:FindFirstChild("Fruits")
        if folder then
            for _,f in ipairs(folder:GetChildren()) do AddESP(f,"FRUIT") end
        end
    end
end

-- RENDER
local function Render()
    Clear()
    local tab = Main:GetAttribute("Tab") or "HOME"

    if tab == "HOME" then
        Label("LONGDZ SADBOI BETA")
        Button("Đổi màu giao diện",function()
            Config.Theme = Color3.fromRGB(math.random(50,255),math.random(50,255),math.random(50,255))
            Border.Color = Config.Theme
            Title.TextColor3 = Config.Theme
            RefreshESP()
        end)
        Button("Tắt tất cả + Xóa menu",function()
            SetFly(false)
            ClearESP()
            Gui:Destroy()
        end)

    elseif tab == "MAIN" then
        Label("FARM")
        Button("Auto Farm Level",function() end)
        Button("Auto Farm Boss",function() end)
        Button("Select Monster",function() end)
        Button("Select Boss",function() end)
        Button("Weapon: Melee",function() end)
        Button("Auto Skill Z / X / C / V / F",function() end)

    elseif tab == "PVP" then
        Label("ESP")
        Button("ESP Player: "..tostring(Config.ESPPlayer),function()
            Config.ESPPlayer = not Config.ESPPlayer
            RefreshESP()
            Render()
        end)
        Button("ESP Monster/Boss: "..tostring(Config.ESPMonster),function()
            Config.ESPMonster = not Config.ESPMonster
            RefreshESP()
            Render()
        end)
        Button("ESP Fruit: "..tostring(Config.ESPFruit),function()
            Config.ESPFruit = not Config.ESPFruit
            RefreshESP()
            Render()
        end)

    elseif tab == "SETTING" then
        Label("CÀI ĐẶT")
        Button("Fly: "..tostring(Config.Fly),function()
            SetFly(not Config.Fly)
            Render()
        end)
        Button("Fly Speed: "..Config.FlySpeed,function()
            Config.FlySpeed = Config.FlySpeed + 10
            if Config.FlySpeed > 100 then Config.FlySpeed = 1 end
            Render()
        end)
        Button("Walk Speed: "..Config.WalkSpeed,function()
            Config.WalkSpeed = Config.WalkSpeed + 10
            if Config.WalkSpeed > 100 then Config.WalkSpeed = 1 end
            ApplyWalkSpeed()
            Render()
        end)
        Button("Noclip: "..tostring(Config.Noclip),function()
            Config.Noclip = not Config.Noclip
            Render()
        end)
    end
end

for _,name in ipairs({"HOME","MAIN","PVP","SETTING"}) do
    local b = Instance.new("TextButton")
    b.Size = UDim2.fromOffset(75,32)
    b.BackgroundColor3 = Color3.fromRGB(15,25,40)
    b.TextColor3 = Config.Theme
    b.Text = name
    b.TextSize = 11
    b.Font = Enum.Font.GothamBold
    b.Parent = Tabs
    b.Activated:Connect(function()
        Main:SetAttribute("Tab",name)
        Render()
    end)
end

Player.CharacterAdded:Connect(function()
    task.wait(1)
    ApplyWalkSpeed()
    if Config.Fly then SetFly(true) end
end)

Main:SetAttribute("Tab","HOME")
Render()
