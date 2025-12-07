-- Roblox UI generator (place this in a LocalScript under StarterPlayerScripts or StarterGui)
-- Creates a square, centered panel (not fullscreen) with the title "Best ADM Scripts" and 4 rectangular buttons.

local Players = game:GetService("Players")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Create ScreenGui
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "BestADMPanelGui"
screenGui.ResetOnSpawn = false
screenGui.Parent = playerGui

-- Main Frame (square-shaped, not full screen)
local panel = Instance.new("Frame")
panel.Name = "Panel"
panel.Size = UDim2.new(0, 360, 0, 360) -- square shape (360x360 pixels)
panel.Position = UDim2.new(0.5, -180, 0.5, -180) -- center
panel.AnchorPoint = Vector2.new(0.5, 0.5)
panel.BackgroundColor3 = Color3.fromRGB(245, 245, 220) -- warm off-white (adjust as you like)
panel.BorderSizePixel = 0
panel.Parent = screenGui

-- Round corners using UIStroke + UIGradient optional (requires Roblox Studio UI features)
local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 12)
corner.Parent = panel

local panelPadding = Instance.new("UIPadding")
panelPadding.PaddingTop = UDim.new(0, 18)
panelPadding.PaddingLeft = UDim.new(0, 18)
panelPadding.PaddingRight = UDim.new(0, 18)
panelPadding.PaddingBottom = UDim.new(0, 18)
panelPadding.Parent = panel

-- Title Label
local title = Instance.new("TextLabel")
title.Name = "Title"
title.Size = UDim2.new(1, 0, 0, 48)
title.Position = UDim2.new(0, 0, 0, 0)
title.BackgroundTransparency = 1
title.Text = "Best ADM Scripts"
title.Font = Enum.Font.GothamBold
title.TextSize = 22
title.TextColor3 = Color3.fromRGB(30, 30, 30)
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = panel

-- Divider line under title
local divider = Instance.new("Frame")
divider.Name = "Divider"
divider.Size = UDim2.new(1, 0, 0, 2)
divider.Position = UDim2.new(0, 0, 0, 52)
divider.BackgroundColor3 = Color3.fromRGB(220, 220, 220)
divider.BorderSizePixel = 0
divider.Parent = panel

-- Container for buttons
local buttonsContainer = Instance.new("Frame")
buttonsContainer.Name = "ButtonsContainer"
buttonsContainer.Size = UDim2.new(1, 0, 1, -68) -- leave room for title
buttonsContainer.Position = UDim2.new(0, 0, 0, 64)
buttonsContainer.BackgroundTransparency = 1
buttonsContainer.Parent = panel

local layout = Instance.new("UIListLayout")
layout.FillDirection = Enum.FillDirection.Vertical
layout.SortOrder = Enum.SortOrder.LayoutOrder
layout.Padding = UDim.new(0, 12)
layout.HorizontalAlignment = Enum.HorizontalAlignment.Center
layout.Parent = buttonsContainer

local function makeButton(name, text)
    local btn = Instance.new("TextButton")
    btn.Name = name
    btn.Size = UDim2.new(0.9, 0, 0, 48) -- rectangular, decent size
    btn.AnchorPoint = Vector2.new(0.5, 0)
    btn.Position = UDim2.new(0.5, 0, 0, 0)
    btn.BackgroundColor3 = Color3.fromRGB(255, 165, 60) -- orange-ish button
    btn.BorderSizePixel = 0
    btn.AutoButtonColor = true
    btn.Font = Enum.Font.Gotham
    btn.TextSize = 18
    btn.Text = text
    btn.TextColor3 = Color3.fromRGB(255,255,255)

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 8)
    corner.Parent = btn

    btn.Parent = buttonsContainer
    return btn
end

-- Create the loading screen (small overlay)
local loadingFrame = Instance.new("Frame")
loadingFrame.Name = "LoadingFrame"
loadingFrame.Size = UDim2.new(0, 220, 0, 90)
loadingFrame.Position = UDim2.new(0.5, -110, 0.5, -45)
loadingFrame.AnchorPoint = Vector2.new(0.5, 0.5)
loadingFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
loadingFrame.BackgroundTransparency = 0.3
loadingFrame.Visible = false
loadingFrame.Parent = screenGui

local loadingCorner = Instance.new("UICorner")
loadingCorner.CornerRadius = UDim.new(0, 10)
loadingCorner.Parent = loadingFrame

local loadingText = Instance.new("TextLabel")
loadingText.Size = UDim2.new(1, 0, 1, 0)
loadingText.BackgroundTransparency = 1
loadingText.Text = "Loading..."
loadingText.Font = Enum.Font.GothamBold
loadingText.TextSize = 22
loadingText.TextColor3 = Color3.fromRGB(255,255,255)
loadingText.Parent = loadingFrame

local function showLoading()
    loadingFrame.Visible = true
end)
end

-- Create the 4 buttons
local btn1 = makeButton("PetDuperBtn", "Pet Duper")
local btn2 = makeButton("CopyHouseBtn", "Copy House")
local btn3 = makeButton("UnliCashBtn", "Unli Cash")
local btn4 = makeButton("SpawnEggsBtn", "Spawn Eggs")

-- Simple example click handlers (replace with your actual logic)
btn1.MouseButton1Click:Connect(function()
    showLoading() -- loading screen
    print("Pet Duper clicked")
    -- Place your Pet Duper script or remote invoke here
end)

btn2.MouseButton1Click:Connect(function()
    showLoading() -- loading screen
    print("Copy House clicked")
    -- Place your Copy House script here
end)

btn3.MouseButton1Click:Connect(function()
    showLoading() -- loading screen
    print("Unli Cash clicked")
    -- Place your Unli Cash script here
end)

btn4.MouseButton1Click:Connect(function()
    showLoading() -- loading screen
    print("Spawn Eggs clicked")
    -- Place your Spawn Eggs script here
end)

-- Optional: close button (small X in top-right corner of panel)
local closeBtn = Instance.new("TextButton")
closeBtn.Name = "CloseBtn"
closeBtn.Size = UDim2.new(0, 28, 0, 28)
closeBtn.Position = UDim2.new(1, -34, 0, 6)
closeBtn.AnchorPoint = Vector2.new(0, 0)
closeBtn.BackgroundTransparency = 0.2
closeBtn.BackgroundColor3 = Color3.fromRGB(200, 60, 60)
closeBtn.Text = "X"
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 18
closeBtn.TextColor3 = Color3.fromRGB(255,255,255)
closeBtn.BorderSizePixel = 0
closeBtn.Parent = panel

local closeCorner = Instance.new("UICorner")
closeCorner.CornerRadius = UDim.new(0, 6)
closeCorner.Parent = closeBtn

closeBtn.MouseButton1Click:Connect(function()
    screenGui:Destroy()
end)

-- END of script
