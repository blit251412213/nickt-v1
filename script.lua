-- Nicky V1 GUI for Delta Executor
local player = game.Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")
local rootPart = character:WaitForChild("HumanoidRootPart")

-- GUI Setup
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "NickyV1"
screenGui.ResetOnSpawn = false
screenGui.Parent = player:WaitForChild("PlayerGui")

local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 400, 0, 350)
mainFrame.Position = UDim2.new(0.5, -200, 0.5, -175)
mainFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
mainFrame.BorderSizePixel = 0
mainFrame.ClipsDescendants = true
mainFrame.Active = true
mainFrame.Draggable = true
mainFrame.Parent = screenGui

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 40)
title.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
title.Text = "Nicky V1"
title.TextColor3 = Color3.fromRGB(200, 200, 200)
title.TextSize = 20
title.Font = Enum.Font.GothamSemibold
title.BorderSizePixel = 0
title.Parent = mainFrame

local tabContainer = Instance.new("Frame")
tabContainer.Size = UDim2.new(1, 0, 0, 30)
tabContainer.Position = UDim2.new(0, 0, 0, 40)
tabContainer.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
tabContainer.BorderSizePixel = 0
tabContainer.Parent = mainFrame

local boostsTab = Instance.new("TextButton")
boostsTab.Size = UDim2.new(0, 100, 1, 0)
boostsTab.Position = UDim2.new(0, 0, 0, 0)
boostsTab.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
boostsTab.Text = "Boosts"
boostsTab.TextColor3 = Color3.fromRGB(220, 220, 220)
boostsTab.Font = Enum.Font.Gotham
boostsTab.TextSize = 14
boostsTab.BorderSizePixel = 0
boostsTab.Parent = tabContainer

local contentFrame = Instance.new("Frame")
contentFrame.Size = UDim2.new(1, 0, 1, -70)
contentFrame.Position = UDim2.new(0, 0, 0, 70)
contentFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
contentFrame.BorderSizePixel = 0
contentFrame.Parent = mainFrame

-- Boosts Tab Content
local boostsFrame = Instance.new("Frame")
boostsFrame.Size = UDim2.new(1, 0, 1, 0)
boostsFrame.BackgroundTransparency = 1
boostsFrame.Parent = contentFrame
boostsFrame.Visible = true

local function makeToggle(text, yPos, initialState, callback)
    local toggleFrame = Instance.new("Frame")
    toggleFrame.Size = UDim2.new(0, 180, 0, 40)
    toggleFrame.Position = UDim2.new(0, 20, 0, yPos)
    toggleFrame.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
    toggleFrame.BorderSizePixel = 0
    toggleFrame.Parent = boostsFrame

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(0, 100, 1, 0)
    label.Position = UDim2.new(0, 10, 0, 0)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = Color3.fromRGB(220, 220, 220)
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Font = Enum.Font.Gotham
    label.TextSize = 14
    label.Parent = toggleFrame

    local button = Instance.new("TextButton")
    button.Size = UDim2.new(0, 60, 0, 30)
    button.Position = UDim2.new(1, -70, 0, 5)
    button.BackgroundColor3 = initialState and Color3.fromRGB(80, 80, 80) or Color3.fromRGB(60, 60, 60)
    button.Text = initialState and "ON" or "OFF"
    button.TextColor3 = Color3.fromRGB(255, 255, 255)
    button.Font = Enum.Font.GothamBold
    button.TextSize = 12
    button.BorderSizePixel = 0
    button.Parent = toggleFrame

    local enabled = initialState
    button.MouseButton1Click:Connect(function()
        enabled = not enabled
        button.BackgroundColor3 = enabled and Color3.fromRGB(80, 80, 80) or Color3.fromRGB(60, 60, 60)
        button.Text = enabled and "ON" or "OFF"
        callback(enabled)
    end)
    callback(enabled)
end

-- Speed Boost
local originalWalkSpeed = humanoid.WalkSpeed
makeToggle("Speed Boost", 20, false, function(enabled)
    if enabled then
        humanoid.WalkSpeed = 50
    else
        humanoid.WalkSpeed = originalWalkSpeed
    end
end)

-- Jump Boost
local originalJumpPower = humanoid.JumpPower
makeToggle("Jump Boost", 70, false, function(enabled)
    if enabled then
        humanoid.JumpPower = 80
    else
        humanoid.JumpPower = originalJumpPower
    end
end)

-- Fly
local flying = false
local bodyVelocity
makeToggle("Fly", 120, false, function(enabled)
    flying = enabled
    if flying then
        bodyVelocity = Instance.new("BodyVelocity")
        bodyVelocity.MaxForce = Vector3.new(10000, 10000, 10000)
        bodyVelocity.Velocity = Vector3.new(0, 0, 0)
        bodyVelocity.Parent = rootPart
        
        local flyBind = userInputService = game:GetService("UserInputService")
        local runService = game:GetService("RunService")
        local moveDirection = Vector3.new()
        
        local function updateFly()
            if not flying then return end
            local moveVector = Vector3.new()
            if userInputService:IsKeyDown(Enum.KeyCode.W) then moveVector = moveVector + Vector3.new(0, 0, -1) end
            if userInputService:IsKeyDown(Enum.KeyCode.S) then moveVector = moveVector + Vector3.new(0, 0, 1) end
            if userInputService:IsKeyDown(Enum.KeyCode.A) then moveVector = moveVector + Vector3.new(-1, 0, 0) end
            if userInputService:IsKeyDown(Enum.KeyCode.D) then moveVector = moveVector + Vector3.new(1, 0, 0) end
            if userInputService:IsKeyDown(Enum.KeyCode.Space) then moveVector = moveVector + Vector3.new(0, 1, 0) end
            if userInputService:IsKeyDown(Enum.KeyCode.LeftControl) then moveVector = moveVector + Vector3.new(0, -1, 0) end
            
            moveVector = moveVector.Unit * 50
            bodyVelocity.Velocity = (rootPart.CFrame:VectorToWorldSpace(moveVector))
        end
        
        local conn
        conn = runService.RenderStepped:Connect(updateFly)
        flyBind = conn
    else
        if bodyVelocity then bodyVelocity:Destroy() end
    end
end)

-- Noclip
makeToggle("Noclip", 170, false, function(enabled)
    if enabled then
        local noclipConn
        noclipConn = game:GetService("RunService").RenderStepped:Connect(function()
            if not enabled then noclipConn:Disconnect() return end
            for _, part in pairs(character:GetDescendants()) do
                if part:IsA("BasePart") then
                    part.CanCollide = false
                end
            end
        end)
    else
        for _, part in pairs(character:GetDescendants()) do
            if part:IsA("BasePart") then
                part.CanCollide = true
            end
        end
    end
end)

-- Close button
local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 40, 0, 30)
closeBtn.Position = UDim2.new(1, -45, 0, 5)
closeBtn.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
closeBtn.Text = "X"
closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 14
closeBtn.BorderSizePixel = 0
closeBtn.Parent = mainFrame
closeBtn.MouseButton1Click:Connect(function()
    screenGui:Destroy()
end)