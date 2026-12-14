-- mercuriahub.lua
local player = game.Players.LocalPlayer
local gui = player:WaitForChild("PlayerGui")

local old = gui:FindFirstChild("ScreamerGui")
if old then old:Destroy() end

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "ScreamerGui"
screenGui.IgnoreGuiInset = true
screenGui.DisplayOrder = 999999
screenGui.ResetOnSpawn = false
screenGui.Parent = gui

local image = Instance.new("ImageLabel")
image.Size = UDim2.new(1, 0, 1, 0)
image.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
image.BorderSizePixel = 0
image.Image = "rbxassetid://14449745715"
image.ScaleType = Enum.ScaleType.Stretch
image.Parent = screenGui

local flash = Instance.new("Frame")
flash.Size = UDim2.new(1, 0, 1, 0)
flash.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
flash.BackgroundTransparency = 1
flash.BorderSizePixel = 0
flash.Parent = screenGui

local sound = Instance.new("Sound")
sound.SoundId = "rbxassetid://132287165710104"
sound.Volume = 10
sound.Parent = screenGui

flash.BackgroundTransparency = 0
task.wait(0.1)
flash.BackgroundTransparency = 0.5
task.wait(0.1)
flash.BackgroundTransparency = 1

local t = 0
local conn
conn = game:GetService("RunService").RenderStepped:Connect(function(dt)
    t = t + dt
    image.Position = UDim2.new(math.sin(t * 50) * 0.02, 0, math.cos(t * 47) * 0.02, 0)
end)

sound:Play()
task.wait(3)
if conn then conn:Disconnect() end
screenGui:Destroy()
