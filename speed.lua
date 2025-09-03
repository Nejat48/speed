loadstring([[
-- Speed Control GUI Script for Roblox (Loadstring Version)
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Remove existing GUI if it exists
if playerGui:FindFirstChild("SpeedControlGUI") then
    playerGui:FindFirstChild("SpeedControlGUI"):Destroy()
end

-- Create ScreenGui
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "SpeedControlGUI"
screenGui.ResetOnSpawn = false
screenGui.Parent = playerGui

-- Main Frame
local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.Size = UDim2.new(0, 300, 0, 150)
mainFrame.Position = UDim2.new(0, 10, 0, 10)
mainFrame.BackgroundColor3 = Color3.new(0.1, 0.1, 0.1)
mainFrame.BorderSizePixel = 2
mainFrame.BorderColor3 = Color3.new(0.3, 0.3, 0.3)
mainFrame.Active = true
mainFrame.Draggable = true
mainFrame.Parent = screenGui

-- Title Label
local titleLabel = Instance.new("TextLabel")
titleLabel.Name = "TitleLabel"
titleLabel.Size = UDim2.new(1, 0, 0, 30)
titleLabel.Position = UDim2.new(0, 0, 0, 0)
titleLabel.BackgroundColor3 = Color3.new(0.2, 0.2, 0.2)
titleLabel.BorderSizePixel = 0
titleLabel.Text = "Speed Control"
titleLabel.TextColor3 = Color3.new(1, 1, 1)
titleLabel.TextScaled = true
titleLabel.Font = Enum.Font.SourceSansBold
titleLabel.Parent = mainFrame

-- Speed Value Label
local speedLabel = Instance.new("TextLabel")
speedLabel.Name = "SpeedLabel"
speedLabel.Size = UDim2.new(1, 0, 0, 25)
speedLabel.Position = UDim2.new(0, 0, 0, 35)
speedLabel.BackgroundTransparency = 1
speedLabel.Text = "Speed: 16"
speedLabel.TextColor3 = Color3.new(1, 1, 1)
speedLabel.TextScaled = true
speedLabel.Font = Enum.Font.SourceSans
speedLabel.Parent = mainFrame

-- Slider Frame
local sliderFrame = Instance.new("Frame")
sliderFrame.Name = "SliderFrame"
sliderFrame.Size = UDim2.new(0.9, 0, 0, 20)
sliderFrame.Position = UDim2.new(0.05, 0, 0, 70)
sliderFrame.BackgroundColor3 = Color3.new(0.3, 0.3, 0.3)
sliderFrame.BorderSizePixel = 1
sliderFrame.BorderColor3 = Color3.new(0.5, 0.5, 0.5)
sliderFrame.Parent = mainFrame

-- Slider Button
local sliderButton = Instance.new("TextButton")
sliderButton.Name = "SliderButton"
sliderButton.Size = UDim2.new(0, 20, 1, 0)
sliderButton.Position = UDim2.new(0, 0, 0, 0)
sliderButton.BackgroundColor3 = Color3.new(0.7, 0.7, 0.7)
sliderButton.BorderSizePixel = 1
sliderButton.BorderColor3 = Color3.new(0.8, 0.8, 0.8)
sliderButton.Text = ""
sliderButton.Parent = sliderFrame

-- Default Button
local defaultButton = Instance.new("TextButton")
defaultButton.Name = "DefaultButton"
defaultButton.Size = UDim2.new(0.4, 0, 0, 35)
defaultButton.Position = UDim2.new(0.3, 0, 0, 105)
defaultButton.BackgroundColor3 = Color3.new(0.2, 0.4, 0.8)
defaultButton.BorderSizePixel = 1
defaultButton.BorderColor3 = Color3.new(0.4, 0.6, 1)
defaultButton.Text = "DEFAULT"
defaultButton.TextColor3 = Color3.new(1, 1, 1)
defaultButton.TextScaled = true
defaultButton.Font = Enum.Font.SourceSansBold
defaultButton.Parent = mainFrame

-- Variables
local dragging = false
local defaultSpeed = 16
local minSpeed = 0
local maxSpeed = 200

-- Functions
local function updateSpeed(speed)
    local character = player.Character
    if character and character:FindFirstChild("Humanoid") then
        character.Humanoid.WalkSpeed = speed
        speedLabel.Text = "Speed: " .. math.floor(speed)
    end
end

local function updateSliderPosition(speed)
    local percentage = (speed - minSpeed) / (maxSpeed - minSpeed)
    local maxPos = sliderFrame.AbsoluteSize.X - sliderButton.AbsoluteSize.X
    sliderButton.Position = UDim2.new(0, percentage * maxPos, 0, 0)
end

local function getSpeedFromSliderPosition()
    local maxPos = sliderFrame.AbsoluteSize.X - sliderButton.AbsoluteSize.X
    local currentPos = sliderButton.Position.X.Offset
    local percentage = currentPos / maxPos
    return minSpeed + (percentage * (maxSpeed - minSpeed))
end

-- Slider Events
sliderButton.MouseButton1Down:Connect(function()
    dragging = true
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
        local mousePos = UserInputService:GetMouseLocation()
        local framePos = sliderFrame.AbsolutePosition.X
        local frameSize = sliderFrame.AbsoluteSize.X
        local buttonSize = sliderButton.AbsoluteSize.X
        
        local relativePos = mousePos.X - framePos
        local maxPos = frameSize - buttonSize
        
        -- Clamp position
        relativePos = math.max(0, math.min(relativePos, maxPos))
        
        sliderButton.Position = UDim2.new(0, relativePos, 0, 0)
        
        local speed = getSpeedFromSliderPosition()
        updateSpeed(speed)
    end
end)

-- Default Button Event
defaultButton.MouseButton1Click:Connect(function()
    updateSpeed(defaultSpeed)
    updateSliderPosition(defaultSpeed)
end)

-- Handle character respawn
local function onCharacterAdded(character)
    character:WaitForChild("Humanoid")
    wait(0.1)
    updateSpeed(getSpeedFromSliderPosition())
end

if player.Character then
    onCharacterAdded(player.Character)
end
player.CharacterAdded:Connect(onCharacterAdded)

-- Initialize
updateSpeed(defaultSpeed)
updateSliderPosition(defaultSpeed)

print("Speed Control GUI loaded successfully!")
]])()