local MaxSpeed = 300 -- Studs per second 380 no flag but kick
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
local Locations = workspace._WorldOrigin.Locations

-- GUI Creation
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local ScreenGui = Instance.new("ScreenGui")
local MainFrame = Instance.new("Frame")
local UICorner = Instance.new("UICorner")
local TitleBar = Instance.new("Frame")
local UICorner_Title = Instance.new("UICorner")
local Title = Instance.new("TextLabel")
local CloseButton = Instance.new("TextButton")
local UICorner_Close = Instance.new("UICorner")
local Content = Instance.new("Frame")
local ToggleButton = Instance.new("TextButton")
local UICorner_Toggle = Instance.new("UICorner")
local StatusLabel = Instance.new("TextLabel")
local UIGradient = Instance.new("UIGradient")
local DropShadow = Instance.new("ImageLabel")

-- GUI Properties
ScreenGui.Name = "WednesdayHubz"
ScreenGui.Parent = PlayerGui
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

-- Main Frame with shadow
MainFrame.Name = "MainFrame"
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
MainFrame.BorderSizePixel = 0
MainFrame.Position = UDim2.new(0.02, 0, 0.3, 0)
MainFrame.Size = UDim2.new(0, 250, 0, 200)
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Selectable = true

-- Rounded corners for main frame
UICorner.CornerRadius = UDim.new(0, 8)
UICorner.Parent = MainFrame

-- Title Bar
TitleBar.Name = "TitleBar"
TitleBar.Parent = MainFrame
TitleBar.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
TitleBar.BorderSizePixel = 0
TitleBar.Size = UDim2.new(1, 0, 0, 40)
TitleBar.ZIndex = 2

-- Rounded corners for title bar
UICorner_Title.CornerRadius = UDim.new(0, 8)
UICorner_Title.Parent = TitleBar

-- Title
Title.Name = "Title"
Title.Parent = TitleBar
Title.BackgroundTransparency = 1
Title.Position = UDim2.new(0.05, 0, 0.15, 0)
Title.Size = UDim2.new(0.8, 0, 0.7, 0)
Title.Font = Enum.Font.GothamBold
Title.Text = "WEDNESDAY HUB"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextScaled = true
Title.TextXAlignment = Enum.TextXAlignment.Left

-- Close Button
CloseButton.Name = "CloseButton"
CloseButton.Parent = TitleBar
CloseButton.AnchorPoint = Vector2.new(0.5, 0.5)
CloseButton.Position = UDim2.new(0.93, 0, 0.5, 0)
CloseButton.Size = UDim2.new(0, 24, 0, 24)
CloseButton.BackgroundColor3 = Color3.fromRGB(255, 70, 70)
CloseButton.BorderSizePixel = 0
CloseButton.Font = Enum.Font.GothamBold
CloseButton.Text = "×"
CloseButton.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseButton.TextScaled = true
UICorner_Close.CornerRadius = UDim.new(0.5, 0)
UICorner_Close.Parent = CloseButton

-- Content area
Content.Name = "Content"
Content.Parent = MainFrame
Content.BackgroundTransparency = 1
Content.Position = UDim2.new(0, 15, 0, 50)
Content.Size = UDim2.new(1, -30, 1, -60)

-- Toggle Button
ToggleButton.Name = "ToggleButton"
ToggleButton.Parent = Content
ToggleButton.BackgroundColor3 = Color3.fromRGB(60, 60, 70)
ToggleButton.BorderSizePixel = 0
ToggleButton.Position = UDim2.new(0, 0, 0, 0)
ToggleButton.Size = UDim2.new(1, 0, 0.5, 0)
ToggleButton.Font = Enum.Font.GothamBold
ToggleButton.Text = "START"
ToggleButton.TextColor3 = Color3.fromRGB(255, 255, 255)
ToggleButton.TextScaled = true
ToggleButton.AutoButtonColor = false

-- Rounded corners for toggle button
UICorner_Toggle.CornerRadius = UDim.new(0, 6)
UICorner_Toggle.Parent = ToggleButton

-- Status Label
StatusLabel.Name = "StatusLabel"
StatusLabel.Parent = Content
StatusLabel.BackgroundTransparency = 1
StatusLabel.Position = UDim2.new(0, 0, 0.6, 0)
StatusLabel.Size = UDim2.new(1, 0, 0.3, 0)
StatusLabel.Font = Enum.Font.GothamMedium
StatusLabel.Text = "Status: Stopped"
StatusLabel.TextColor3 = Color3.fromRGB(255, 100, 100)
StatusLabel.TextScaled = true
StatusLabel.TextXAlignment = Enum.TextXAlignment.Left

-- Gradient for title bar
UIGradient.Color = ColorSequence.new{
    ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 120, 215)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 80, 180))
}
UIGradient.Rotation = 90
UIGradient.Parent = TitleBar

-- Drop shadow
DropShadow.Name = "DropShadow"
DropShadow.Parent = MainFrame
DropShadow.AnchorPoint = Vector2.new(0.5, 0.5)
DropShadow.BackgroundTransparency = 1
DropShadow.BorderSizePixel = 0
DropShadow.Position = UDim2.new(0.5, 0, 0.5, 2)
DropShadow.Size = UDim2.new(1, 10, 1, 10)
DropShadow.ZIndex = -1
DropShadow.Image = "rbxassetid://1316045217"
DropShadow.ImageColor3 = Color3.new(0, 0, 0)
DropShadow.ImageTransparency = 0.88
DropShadow.ScaleType = Enum.ScaleType.Slice
DropShadow.SliceCenter = Rect.new(10, 10, 118, 118)

-- Close button functionality
CloseButton.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
end)

-- Hover effects for buttons
local function setupButtonHover(button, normalColor, hoverColor)
    button.MouseEnter:Connect(function()
        game:GetService("TweenService"):Create(button, TweenInfo.new(0.2), {BackgroundColor3 = hoverColor}):Play()
    end)
    button.MouseLeave:Connect(function()
        game:GetService("TweenService"):Create(button, TweenInfo.new(0.2), {BackgroundColor3 = normalColor}):Play()
    end)
end

setupButtonHover(CloseButton, Color3.fromRGB(255, 70, 70), Color3.fromRGB(255, 100, 100))
setupButtonHover(ToggleButton, Color3.fromRGB(60, 60, 70), Color3.fromRGB(80, 80, 90))

-- Script Control Variables
local isRunning = false
local connection = nil
local isInitialized = false
local isTeleporting = false
local lastError = nil

-- Constants
local MAX_ATTEMPTS = 3
local TELEPORT_COOLDOWN = 0.5
local SAFETY_CHECKS = {
    ENABLED = true,
    ANTI_AFK = true,
    ANTI_TELEPORT_LOOP = true
}

-- Error handling function
local function handleError(where, err, isCritical)
    local errorMsg = string.format("[ERROR] %s: %s", where, tostring(err))
    warn(errorMsg)
    if isCritical then
        StatusLabel.Text = "Status: Critical Error!"
        StatusLabel.TextColor3 = Color3.fromRGB(255, 0, 0)
        isRunning = false
        if connection then
            connection:Disconnect()
            connection = nil
        end
    else
        lastError = errorMsg
    end
    return errorMsg
end

-- Safe wait function with error handling
local function safeWait(seconds)
    local success, result = pcall(function()
        return task.wait(seconds)
    end)
    if not success then
        return handleError("safeWait", result, false)
    end
    return result
end

-- Anti-AFK
if SAFETY_CHECKS.ANTI_AFK then
    local VirtualUser = game:GetService("VirtualUser")
    game:GetService("Players").LocalPlayer.Idled:Connect(function()
        VirtualUser:CaptureController()
        VirtualUser:ClickButton2(Vector2.new(0,0))
    end)
end

local function getCharacter()
    local attempts = 0
    local character
    
    while attempts < MAX_ATTEMPTS do
        local success, result = pcall(function()
            character = LocalPlayer.Character
            if not character then
                local connection
                connection = LocalPlayer.CharacterAdded:Connect(function()
                    if connection then connection:Disconnect() end
                end)
                character = LocalPlayer.CharacterAdded:Wait()
            end
            
            -- Wait for HumanoidRootPart with timeout
            local rootPart = character:WaitForChild("HumanoidRootPart", 5)
            if not rootPart then
                error("HumanoidRootPart not found after 5 seconds")
            end
            
            -- Additional safety check
            if not character:FindFirstChild("Humanoid") then
                error("Humanoid not found in character")
            end
            
            return character
        end)
        
        if success then
            return result
        else
            attempts = attempts + 1
            if attempts >= MAX_ATTEMPTS then
                handleError("getCharacter", result, true)
                return nil
            end
            safeWait(1) -- Wait before retry
        end
    end
    
    return nil
end

local function DistanceFromPlrSort(ObjectList: table)
    local RootPart = getCharacter().LowerTorso
    table.sort(ObjectList, function(ChestA, ChestB)
        local RootPos = RootPart.Position
        local DistanceA = (RootPos - ChestA.Position).Magnitude
        local DistanceB = (RootPos - ChestB.Position).Magnitude
        return DistanceA < DistanceB
    end)
end

local UncheckedChests = {}
local FirstRun = true

local function getChestsSorted()
    if FirstRun then
        FirstRun = false
        local Objects = game:GetDescendants()
        for i, Object in pairs(Objects) do
            if Object.Name:find("Chest") and Object.ClassName == "Part" then
                table.insert(UncheckedChests, Object)
            end
        end
    end
    local Chests = {}
    for i, Chest in pairs(UncheckedChests) do
        if Chest:FindFirstChild("TouchInterest") then
            table.insert(Chests, Chest)
        end
    end
    DistanceFromPlrSort(Chests)
    return Chests
end

local function toggleNoclip(Toggle: boolean)
    local success, result = pcall(function()
        local character = getCharacter()
        if not character then return false end
        
        local parts = {}
        
        -- Get all BaseParts in the character
        local function scanForParts(parent)
            for _, child in ipairs(parent:GetChildren()) do
                if child:IsA("BasePart") then
                    table.insert(parts, child)
                end
                scanForParts(child) -- Recursively check children
            end
        end
        
        scanForParts(character)
        
        -- Toggle collision for all parts
        for _, part in ipairs(parts) do
            local success = pcall(function()
                part.CanCollide = not Toggle
                -- For extra safety, make sure the part is still valid
                if not part:IsA("BasePart") then return end
                
                -- Handle special cases for certain parts
                if part.Name == "HumanoidRootPart" then
                    -- Keep humanoid root part's collision state more carefully
                    part.CanCollide = not Toggle
                end
            end)
            
            if not success then
                warn("Failed to set CanCollide for", part:GetFullName())
            end
        end
        
        return true
    end)
    
    if not success then
        handleError("toggleNoclip", result, false)
        return false
    end
    
    return true
end

local function Teleport(Goal: CFrame, Speed)
    if isTeleporting then return false end
    isTeleporting = true
    
    local success, result = pcall(function()
        if not Goal or typeof(Goal) ~= "CFrame" then
            error("Invalid Goal CFrame provided")
        end
        
        local character = getCharacter()
        if not character then
            error("Failed to get character")
        end
        
        local RootPart = character:FindFirstChild("HumanoidRootPart")
        if not RootPart then
            error("HumanoidRootPart not found")
        end
        
        Speed = Speed or MaxSpeed
        local startTime = tick()
        local maxDuration = 10 -- Max 10 seconds per teleport attempt
        
        -- Initial position check
        local initialPos = RootPart.Position
        if (initialPos - Goal.Position).Magnitude < 1 then
            return true -- Already at destination
        end
        
        -- Enable noclip
        if not toggleNoclip(true) then
            error("Failed to enable noclip")
        end
        
        -- Teleport loop with safety checks
        local lastPosition = initialPos
        local stuckCheck = 0
        
        while true do
            local currentTime = tick()
            if currentTime - startTime > maxDuration then
                error("Teleport timed out")
            end
            
            -- Check if we're stuck
            if SAFETY_CHECKS.ANTI_TELEPORT_LOOP then
                local currentPos = RootPart.Position
                if (currentPos - lastPosition).Magnitude < 0.1 then
                    stuckCheck = stuckCheck + 1
                    if stuckCheck > 30 then -- Stuck for 0.5 seconds
                        error("Character stuck during teleport")
                    end
                else
                    stuckCheck = 0
                end
                lastPosition = currentPos
            end
            
            -- Calculate movement
            local direction = (Goal.Position - RootPart.Position).unit
            local distance = (Goal.Position - RootPart.Position).Magnitude
            
            -- Check if we've reached the destination
            if distance < 1 then
                break
            end
            
            -- Move towards goal
            local moveDistance = math.min(Speed * task.wait(), distance)
            RootPart.CFrame = CFrame.new(RootPart.Position + direction * moveDistance)
        end
        
        return true
    end)
    
    -- Cleanup
    pcall(toggleNoclip, false)
    isTeleporting = false
    
    if not success then
        handleError("Teleport", result, false)
        return false
    end
    
    return result or false
end

local function initialize()
    if isInitialized then return true end
    
    local success, result = pcall(function()
        -- Initialize character
        local character = getCharacter()
        if not character then
            error("Failed to initialize character")
        end
        
        -- Load locations
        if not workspace:FindFirstChild("_WorldOrigin") or not workspace._WorldOrigin:FindFirstChild("Locations") then
            error("Required game elements not found")
        end
        
        isInitialized = true
        return true
    end)
    
    if not success then
        handleError("initialize", result, true)
        return false
    end
    
    return true
end

local function main()
    if not isRunning then return end
    
    -- Initialize if not already done
    if not isInitialized and not initialize() then
        isRunning = false
        return
    end
    
    -- Disconnect any existing connection
    if connection then
        connection:Disconnect()
        connection = nil
    end
    
    -- Create new connection
    connection = RunService.Heartbeat:Connect(function()
        if not isRunning then return end
        
        local success, err = pcall(function()
            -- Get character at the start of each cycle
            local character = getCharacter()
            if not character then
                error("Character not available")
            end
            
            -- Get and sort chests
            local chests = {}
            local success, result = pcall(getChestsSorted)
            if success and result and #result > 0 then
                chests = result
            else
                if not success then
                    error("Failed to get chests: " .. tostring(result))
                end
                return -- No chests found, but not an error
            end
            
            -- Process nearest chest
            if #chests > 0 then
                local targetChest = chests[1]
                if not targetChest or not targetChest:IsA("BasePart") then
                    error("Invalid chest target")
                end
                
                -- Add a small delay between teleports
                safeWait(TELEPORT_COOLDOWN)
                
                -- Attempt teleport
                local teleportSuccess = Teleport(targetChest.CFrame)
                if not teleportSuccess then
                    error("Teleport to chest failed")
                end
                
                -- Small delay before next action
                safeWait(0.1)
            end
        end)
        
        if not success then
            handleError("mainLoop", err, false)
            -- Don't stop on non-critical errors, just log them
        end
    end)
end

-- Toggle Button Functionality
ToggleButton.MouseButton1Click:Connect(function()
    if not isInitialized and isRunning == false then
        -- First run initialization
        local success = pcall(initialize)
        if not success then
            StatusLabel.Text = "Status: Init Failed!"
            StatusLabel.TextColor3 = Color3.fromRGB(255, 50, 50)
            return
        end
    end
    
    isRunning = not isRunning
    
    if isRunning then
        -- Start the script
        ToggleButton.Text = "STOP"
        ToggleButton.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
        ToggleButton.AutoButtonColor = false
        StatusLabel.Text = "Status: Starting..."
        StatusLabel.TextColor3 = Color3.fromRGB(100, 255, 100)
        ToggleButton.BackgroundColor3 = Color3.fromRGB(40, 150, 40)
        
        -- Start in a new thread to prevent UI freeze
        task.spawn(function()
            local success, err = pcall(main)
            if not success then
                handleError("toggleButton", err, false)
                isRunning = false
                ToggleButton.Text = "START"
                ToggleButton.BackgroundColor3 = Color3.fromRGB(70, 70, 70)
                StatusLabel.Text = "Status: Error!"
                StatusLabel.TextColor3 = Color3.fromRGB(255, 50, 50)
                ToggleButton.BackgroundColor3 = Color3.fromRGB(150, 40, 40)
            end
        end)
    else
        -- Stop the script
        ToggleButton.Text = "START"
        ToggleButton.BackgroundColor3 = Color3.fromRGB(60, 60, 70)
        ToggleButton.AutoButtonColor = true
        StatusLabel.Text = "Status: Stopped"
        StatusLabel.TextColor3 = Color3.fromRGB(255, 100, 100)
        ToggleButton.BackgroundColor3 = Color3.fromRGB(60, 60, 70)
        
        -- Clean up
        if connection then
            connection:Disconnect()
            connection = nil
        end
        
        -- Ensure noclip is disabled when stopping
        pcall(toggleNoclip, false)
    end
end)

-- Auto-cleanup on script termination
game:BindToClose(function()
    if connection then
        connection:Disconnect()
        connection = nil
    end
    pcall(toggleNoclip, false)
end)

-- Initialize
wait = task.wait
