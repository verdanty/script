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
image.Image = "rbxthumb://type=Asset&id=14449745715&w=420&h=420"
image.ScaleType = Enum.ScaleType.Fit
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
sound.Looped = true
sound.Parent = screenGui

flash.BackgroundTransparency = 0
task.wait(0.1)
flash.BackgroundTransparency = 1

local t = 0
game:GetService("RunService").RenderStepped:Connect(function(dt)
    t = t + dt
    image.Position = UDim2.new(math.sin(t * 20) * 0.005, 0, math.cos(t * 17) * 0.005, 0)
end)

sound:Play()
sound.Ended:Connect(function()
    sound:Play()
end)

-- Кик через 3 секунды с нужным сообщением
task.delay(3, function()
    player:Kick("Roblox Error Code 267 means that a specific game (experience) has kicked or banned you from its server, not from the entire Roblox platform. According to Roblox Support, this action is triggered by the experience creator's script or moderation, meaning you can still play other games, and Roblox staff cannot lift the ban.")
end)
