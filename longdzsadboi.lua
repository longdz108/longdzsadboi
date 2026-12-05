
-- LONGDZ108 | SINGLE SCRIPT | MOBILE
local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local player = Players.LocalPlayer

local old = player.PlayerGui:FindFirstChild("LONGDZ108")
if old then old:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name = "LONGDZ108"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local accent = Color3.fromRGB(20,110,230)
local dark = Color3.fromRGB(10,12,17)
local panel = Instance.new("Frame")
panel.Size = UDim2.fromOffset(300,240)
panel.Position = UDim2.new(.5,-150,.5,-120)
panel.BackgroundColor3 = dark
panel.Parent = gui

local outline = Instance.new("UIStroke",panel)
outline.Color = accent
Instance.new("UICorner",panel).CornerRadius = UDim.new(0,10)

local function make(class,parent,props)
    local obj = Instance.new(class)
    for k,v in pairs(props) do obj[k]=v end
    obj.Parent=parent
    return obj
end

local header=make("TextButton",panel,{
    Size=UDim2.new(1,0,0,38),
    BackgroundColor3=Color3.fromRGB(20,24,33),
    Text="LONGDZ108",
    TextColor3=Color3.new(1,1,1),
    Font=Enum.Font.GothamBold,
    TextSize=17
})

local close=make("TextButton",panel,{
    Size=UDim2.fromOffset(32,30),
    Position=UDim2.new(1,-35,0,4),
    Text="×",TextSize=22,
    BackgroundColor3=accent,
    TextColor3=Color3.new(1,1,1)
})

local sidebar=make("Frame",panel,{
    Position=UDim2.fromOffset(7,45),
    Size=UDim2.fromOffset(85,185),
    BackgroundColor3=Color3.fromRGB(20,23,30)
})

local content=make("Frame",panel,{
    Position=UDim2.fromOffset(100,45),
    Size=UDim2.fromOffset(193,185),
    BackgroundTransparency=1
})

local pages={}
for _,name in ipairs({"HOME","MAIN","ĐỔI MÀU"}) do
    local p=make("Frame",content,{
        Size=UDim2.fromScale(1,1),
        BackgroundTransparency=1,
        Visible=false
    })
    pages[name]=p
end
pages.HOME.Visible=true

local function show(name)
    for _,p in pairs(pages) do p.Visible=false end
    pages[name].Visible=true
end

local function button(parent,text,y,callback)
    local b=make("TextButton",parent,{
        Size=UDim2.new(1,-10,0,32),
        Position=UDim2.fromOffset(5,y),
        BackgroundColor3=Color3.fromRGB(25,31,43),
        Text=text,
        TextColor3=Color3.new(1,1,1),
        Font=Enum.Font.GothamBold,
        TextSize=12
    })
    Instance.new("UICorner",b).CornerRadius=UDim.new(0,6)
    b.Activated:Connect(callback)
    return b
end

button(sidebar,"HOME",5,function() show("HOME") end)
button(sidebar,"MAIN",43,function() show("MAIN") end)
button(sidebar,"ĐỔI MÀU",81,function() show("ĐỔI MÀU") end)

local function link(url)
    pcall(function()
        game:GetService("GuiService"):OpenBrowserWindow(url)
    end)
end

button(pages.HOME,"♪  TIKTOK",20,function()
    link("https://www.tiktok.com/@long_1107")
end)
button(pages.HOME,"f  FACEBOOK",65,function()
    link("https://www.facebook.com/long.van.long.339559/")
end)

local remote=game:GetService("ReplicatedStorage"):FindFirstChild("LONGDZ108Remote")
local speed=16
local noclip=false
local fly=false
local flyConnection

local function action(name,value)
    if remote then remote:FireServer(name,value) end
end

local function makeMain(text,y,callback)
    return button(pages.MAIN,text,y,callback)
end

local flyButton
flyButton=makeMain("FLY: OFF",5,function()
    fly=not fly
    flyButton.Text="FLY: "..(fly and "ON" or "OFF")
    if flyConnection then flyConnection:Disconnect() end
    if fly then
        flyConnection=game:GetService("RunService").RenderStepped:Connect(function()
            local char=player.Character
            local root=char and char:FindFirstChild("HumanoidRootPart")
            local hum=char and char:FindFirstChildOfClass("Humanoid")
            if root and hum then
                local direction=hum.MoveDirection
                root.AssemblyLinearVelocity=Vector3.new(
                    direction.X*35,
                    18,
                    direction.Z*35
                )
            end
        end)
    end
end)

local noclipButton
noclipButton=makeMain("NOCLIP: OFF",43,function()
    noclip=not noclip
    noclipButton.Text="NOCLIP: "..(noclip and "ON" or "OFF")
end)

game:GetService("RunService").Stepped:Connect(function()
    if noclip then
        local char=player.Character
        if char then
            for _,part in ipairs(char:GetDescendants()) do
                if part:IsA("BasePart") then
                    part.CanCollide=false
                end
            end
        end
    end
end)

makeMain("SPEED +",81,function()
    speed=math.min(speed+5,100)
    action("Speed",speed)
end)
makeMain("SPEED -",119,function()
    speed=math.max(speed-5,16)
    action("Speed",speed)
end)
makeMain("RESET SPAWN",157,function()
    action("Reset")
end)

local colors={
    {"BLUE",Color3.fromRGB(20,110,230)},
    {"RED",Color3.fromRGB(220,40,50)},
    {"GREEN",Color3.fromRGB(30,180,100)},
    {"PURPLE",Color3.fromRGB(145,70,220)},
    {"WHITE",Color3.fromRGB(230,230,230)}
}
for i,item in ipairs(colors) do
    button(pages["ĐỔI MÀU"],item[1],(i-1)*35,function()
        accent=item[2]
        outline.Color=accent
        close.BackgroundColor3=accent
    end)
end

local floating=make("TextButton",gui,{
    Size=UDim2.fromOffset(65,40),
    Position=UDim2.new(0,15,.5,0),
    Text="LONG",
    TextColor3=Color3.new(1,1,1),
    BackgroundColor3=accent,
    Visible=false
})

close.Activated:Connect(function()
    panel.Visible=false
    floating.Visible=true
end)
floating.Activated:Connect(function()
    panel.Visible=true
    floating.Visible=false
end)

local dragging,origin,start
header.InputBegan:Connect(function(input)
    if input.UserInputType==Enum.UserInputType.Touch
    or input.UserInputType==Enum.UserInputType.MouseButton1 then
        dragging=true
        origin=input.Position
        start=panel.Position
    end
end)
UIS.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType==Enum.UserInputType.Touch
    or input.UserInputType==Enum.UserInputType.MouseMovement) then
        local delta=input.Position-origin
        panel.Position=UDim2.new(
            start.X.Scale,start.X.Offset+delta.X,
            start.Y.Scale,start.Y.Offset+delta.Y
        )
    end
end)
UIS.InputEnded:Connect(function(input)
    if input.UserInputType==Enum.UserInputType.Touch
    or input.UserInputType==Enum.UserInputType.MouseButton1 then
        dragging=false
    end
end)

print("LONGDZ108 READY")
