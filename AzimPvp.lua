-- AZIM PvP V2
-- Dark Purple Aim Trainer

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")

local player = Players.LocalPlayer
local gui = Instance.new("ScreenGui")
gui.Name = "AZIM_PvP_V2"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local frame = Instance.new("Frame",gui)
frame.Size = UDim2.fromOffset(240,190)
frame.Position = UDim2.new(.5,-120,.5,-95)
frame.BackgroundColor3 = Color3.fromRGB(25,15,40)

Instance.new("UICorner",frame).CornerRadius = UDim.new(0,12)

local title = Instance.new("TextLabel",frame)
title.Size = UDim2.new(1,0,0,38)
title.BackgroundColor3 = Color3.fromRGB(85,35,135)
title.Text = "AZIM PvP V2"
title.TextColor3 = Color3.new(1,1,1)
title.TextSize = 18

local circle = Instance.new("Frame",gui)
circle.AnchorPoint = Vector2.new(.5,.5)
circle.Position = UDim2.fromScale(.5,.5)
circle.Size = UDim2.fromOffset(150,150)
circle.BackgroundTransparency = 1
circle.Visible = false

local stroke = Instance.new("UIStroke",circle)
stroke.Color = Color3.fromRGB(180,80,255)
stroke.Thickness = 2

Instance.new("UICorner",circle).CornerRadius = UDim.new(1,0)

local enabled = false
local fov = 150

local function button(name,y,callback)
    local b = Instance.new("TextButton",frame)
    b.Position = UDim2.fromOffset(15,y)
    b.Size = UDim2.new(1,-30,0,32)
    b.BackgroundColor3 = Color3.fromRGB(75,35,115)
    b.TextColor3 = Color3.new(1,1,1)
    b.Text = name
    b.MouseButton1Click:Connect(callback)
end

button("Aim Trainer: OFF",50,function()
    enabled = not enabled
    circle.Visible = enabled
end)

button("FOV +",90,function()
    fov = math.min(500,fov+25)
    circle.Size = UDim2.fromOffset(fov,fov)
end)

button("FOV -",130,function()
    fov = math.max(50,fov-25)
    circle.Size = UDim2.fromOffset(fov,fov)
end)

circle.Size = UDim2.fromOffset(fov,fov)
