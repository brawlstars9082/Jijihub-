-- JijiHub | DOORS
-- Delta Executor (Android) - UI starter
-- This file creates the animated menu only.
-- The switches are visual placeholders; they do not grant server-side powers.

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Remove an older copy
local old = playerGui:FindFirstChild("JijiHub")
if old then
    old:Destroy()
end

local gui = Instance.new("ScreenGui")
gui.Name = "JijiHub"
gui.ResetOnSpawn = false
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.Parent = playerGui

local main = Instance.new("Frame")
main.Name = "Main"
main.Size = UDim2.fromOffset(280, 365)
main.Position = UDim2.new(0.5, -140, 0.5, -182)
main.BackgroundColor3 = Color3.fromRGB(20, 17, 29)
main.BorderSizePixel = 0
main.Parent = gui

local mainCorner = Instance.new("UICorner")
mainCorner.CornerRadius = UDim.new(0, 14)
mainCorner.Parent = main

local outline = Instance.new("UIStroke")
outline.Color = Color3.fromRGB(155, 85, 255)
outline.Thickness = 1.6
outline.Parent = main

local scale = Instance.new("UIScale")
scale.Scale = 0.85
scale.Parent = main

local top = Instance.new("Frame")
top.Name = "TopBar"
top.Size = UDim2.new(1, 0, 0, 48)
top.BackgroundColor3 = Color3.fromRGB(34, 25, 48)
top.BorderSizePixel = 0
top.Parent = main

local topCorner = Instance.new("UICorner")
topCorner.CornerRadius = UDim.new(0, 14)
topCorner.Parent = top

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -92, 1, 0)
title.Position = UDim2.fromOffset(14, 0)
title.BackgroundTransparency = 1
title.Text = "JijiHub  |  DOORS"
title.TextColor3 = Color3.fromRGB(220, 195, 255)
title.TextSize = 17
title.Font = Enum.Font.GothamBold
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = top

local minimize = Instance.new("TextButton")
minimize.Size = UDim2.fromOffset(34, 30)
minimize.Position = UDim2.new(1, -44, 0, 9)
minimize.BackgroundColor3 = Color3.fromRGB(85, 55, 115)
minimize.Text = "—"
minimize.TextColor3 = Color3.new(1, 1, 1)
minimize.TextSize = 20
minimize.Font = Enum.Font.GothamBold
minimize.AutoButtonColor = false
minimize.Parent = top
Instance.new("UICorner", minimize).CornerRadius = UDim.new(0, 8)

local content = Instance.new("Frame")
content.Name = "Content"
content.Position = UDim2.fromOffset(12, 58)
content.Size = UDim2.new(1, -24, 1, -70)
content.BackgroundTransparency = 1
content.Parent = main

local list = Instance.new("UIListLayout")
list.Padding = UDim.new(0, 7)
list.SortOrder = Enum.SortOrder.LayoutOrder
list.Parent = content

local features = {
    "ESP",
    "NoClip",
    "Speed",
    "God Mode",
    "Auto Win",
    "Free Revive",
    "TP Players to Me"
}

local states = {}

local function makeToggle(feature, order)
    states[feature] = false

    local button = Instance.new("TextButton")
    button.Name = feature:gsub("%W", "") .. "Toggle"
    button.Size = UDim2.new(1, 0, 0, 34)
    button.BackgroundColor3 = Color3.fromRGB(43, 34, 58)
    button.BorderSizePixel = 0
    button.AutoButtonColor = false
    button.Text = ""
    button.LayoutOrder = order
    button.Parent = content
    Instance.new("UICorner", button).CornerRadius = UDim.new(0, 8)

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -65, 1, 0)
    label.Position = UDim2.fromOffset(11, 0)
    label.BackgroundTransparency = 1
    label.Text = feature
    label.TextColor3 = Color3.fromRGB(240, 235, 248)
    label.TextSize = 13
    label.Font = Enum.Font.GothamMedium
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = button

    local switch = Instance.new("Frame")
    switch.Size = UDim2.fromOffset(42, 22)
    switch.Position = UDim2.new(1, -51, 0.5, -11)
    switch.BackgroundColor3 = Color3.fromRGB(83, 78, 91)
    switch.BorderSizePixel = 0
    switch.Parent = button
    Instance.new("UICorner", switch).CornerRadius = UDim.new(1, 0)

    local knob = Instance.new("Frame")
    knob.Size = UDim2.fromOffset(16, 16)
    knob.Position = UDim2.fromOffset(3, 3)
    knob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    knob.BorderSizePixel = 0
    knob.Parent = switch
    Instance.new("UICorner", knob).CornerRadius = UDim.new(1, 0)

    button.Activated:Connect(function()
        states[feature] = not states[feature]
        local enabled = states[feature]

        TweenService:Create(switch, TweenInfo.new(0.18), {
            BackgroundColor3 = enabled
                and Color3.fromRGB(145, 75, 235)
                or Color3.fromRGB(83, 78, 91)
        }):Play()

        TweenService:Create(knob, TweenInfo.new(0.18), {
            Position = enabled and UDim2.fromOffset(23, 3) or UDim2.fromOffset(3, 3)
        }):Play()

        TweenService:Create(button, TweenInfo.new(0.12), {
            BackgroundColor3 = enabled
                and Color3.fromRGB(58, 42, 79)
                or Color3.fromRGB(43, 34, 58)
        }):Play()
    end)
end

for index, feature in ipairs(features) do
    makeToggle(feature, index)
end

-- Smooth opening animation
TweenService:Create(scale, TweenInfo.new(0.28, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
    Scale = 1
}):Play()

-- Minimize / restore
local minimized = false
minimize.Activated:Connect(function()
    minimized = not minimized
    content.Visible = not minimized
    local targetSize = minimized and UDim2.fromOffset(280, 48) or UDim2.fromOffset(280, 365)
    TweenService:Create(main, TweenInfo.new(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Size = targetSize
    }):Play()
    minimize.Text = minimized and "+" or "—"
end)

-- Touch-friendly dragging from the top bar
local dragging = false
local dragStart
local startPosition

top.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
        or input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPosition = main.Position
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.Touch
        or input.UserInputType == Enum.UserInputType.MouseMovement) then
        local delta = input.Position - dragStart
        main.Position = UDim2.new(
            startPosition.X.Scale,
            startPosition.X.Offset + delta.X,
            startPosition.Y.Scale,
            startPosition.Y.Offset + delta.Y
        )
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
        or input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

print("JijiHub UI loaded.")
