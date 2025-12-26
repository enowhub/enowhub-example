local LoadingScreen = {}

local TweenService = game:GetService("TweenService")
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local screenGui = nil
local loadingFrame = nil
local iconLabel = nil

function LoadingScreen.create()
    screenGui = Instance.new("ScreenGui")
    screenGui.Name = "EnowHubLoadingScreen"
    screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    screenGui.ResetOnSpawn = false
    screenGui.DisplayOrder = 999999999
    screenGui.IgnoreGuiInset = true
    
    local background = Instance.new("Frame")
    background.Name = "Background"
    background.Size = UDim2.new(1, 0, 1, 0)
    background.Position = UDim2.new(0, 0, 0, 0)
    background.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
    background.BackgroundTransparency = 0
    background.BorderSizePixel = 0
    background.ZIndex = 999999
    background.Parent = screenGui
    
    local container = Instance.new("Frame")
    container.Name = "Container"
    container.Size = UDim2.new(0, 400, 0, 350)
    container.Position = UDim2.new(0.5, 0, 0.5, 0)
    container.AnchorPoint = Vector2.new(0.5, 0.5)
    container.BackgroundTransparency = 1
    container.BorderSizePixel = 0
    container.ZIndex = 999999
    container.Parent = background
    
    local iconContainer = Instance.new("Frame")
    iconContainer.Name = "IconContainer"
    iconContainer.Size = UDim2.new(0, 140, 0, 140)
    iconContainer.Position = UDim2.new(0.5, 0, 0.3, 0)
    iconContainer.AnchorPoint = Vector2.new(0.5, 0.5)
    iconContainer.BackgroundColor3 = Color3.fromRGB(88, 101, 242)
    iconContainer.BorderSizePixel = 0
    iconContainer.ZIndex = 999999
    iconContainer.Parent = container
    
    local iconCorner = Instance.new("UICorner")
    iconCorner.CornerRadius = UDim.new(1, 0)
    iconCorner.Parent = iconContainer
    
    iconLabel = Instance.new("ImageLabel")
    iconLabel.Name = "Icon"
    iconLabel.Size = UDim2.new(0.7, 0, 0.7, 0)
    iconLabel.Position = UDim2.new(0.5, 0, 0.5, 0)
    iconLabel.AnchorPoint = Vector2.new(0.5, 0.5)
    iconLabel.BackgroundTransparency = 1
    iconLabel.Image = "rbxassetid://103844172237114"
    iconLabel.ScaleType = Enum.ScaleType.Fit
    iconLabel.ZIndex = 999999
    iconLabel.Parent = iconContainer
    
    local titleLabel = Instance.new("TextLabel")
    titleLabel.Name = "Title"
    titleLabel.Size = UDim2.new(1, -40, 0, 50)
    titleLabel.Position = UDim2.new(0.5, 0, 0.58, 0)
    titleLabel.AnchorPoint = Vector2.new(0.5, 0.5)
    titleLabel.BackgroundTransparency = 1
    titleLabel.Text = "EnowHub"
    titleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    titleLabel.TextSize = 36
    titleLabel.Font = Enum.Font.GothamBold
    titleLabel.ZIndex = 999999
    titleLabel.Parent = container
    
    local discordLabel = Instance.new("TextLabel")
    discordLabel.Name = "Discord"
    discordLabel.Size = UDim2.new(1, -40, 0, 25)
    discordLabel.Position = UDim2.new(0.5, 0, 0.68, 0)
    discordLabel.AnchorPoint = Vector2.new(0.5, 0.5)
    discordLabel.BackgroundTransparency = 1
    discordLabel.Text = "discord.gg/enowhub"
    discordLabel.TextColor3 = Color3.fromRGB(88, 101, 242)
    discordLabel.TextSize = 16
    discordLabel.Font = Enum.Font.Gotham
    discordLabel.ZIndex = 999999
    discordLabel.Parent = container
    
    local statusLabel = Instance.new("TextLabel")
    statusLabel.Name = "Status"
    statusLabel.Size = UDim2.new(1, -40, 0, 30)
    statusLabel.Position = UDim2.new(0.5, 0, 0.8, 0)
    statusLabel.AnchorPoint = Vector2.new(0.5, 0.5)
    statusLabel.BackgroundTransparency = 1
    statusLabel.Text = "Preparing your script..."
    statusLabel.TextColor3 = Color3.fromRGB(180, 180, 180)
    statusLabel.TextSize = 18
    statusLabel.Font = Enum.Font.Gotham
    statusLabel.ZIndex = 999999
    statusLabel.Parent = container
    
    local dotsLabel = Instance.new("TextLabel")
    dotsLabel.Name = "Dots"
    dotsLabel.Size = UDim2.new(0, 60, 0, 30)
    dotsLabel.Position = UDim2.new(0.5, 0, 0.85, 0)
    dotsLabel.AnchorPoint = Vector2.new(0.5, 0.5)
    dotsLabel.BackgroundTransparency = 1
    dotsLabel.Text = ""
    dotsLabel.TextColor3 = Color3.fromRGB(88, 101, 242)
    dotsLabel.TextSize = 24
    dotsLabel.Font = Enum.Font.GothamBold
    dotsLabel.ZIndex = 999999
    dotsLabel.Parent = container
    
    local playerGui = LocalPlayer:WaitForChild("PlayerGui")
    screenGui.Parent = playerGui
    
    loadingFrame = container
    
    LoadingScreen.startAnimations(iconLabel, dotsLabel)
    
    background.BackgroundTransparency = 1
    iconContainer.Size = UDim2.new(0, 0, 0, 0)
    titleLabel.TextTransparency = 1
    discordLabel.TextTransparency = 1
    statusLabel.TextTransparency = 1
    
    local fadeIn = TweenService:Create(background, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        BackgroundTransparency = 0
    })
    
    local iconScaleIn = TweenService:Create(iconContainer, TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Size = UDim2.new(0, 140, 0, 140)
    })
    
    local titleFadeIn = TweenService:Create(titleLabel, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        TextTransparency = 0
    })
    
    local discordFadeIn = TweenService:Create(discordLabel, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        TextTransparency = 0
    })
    
    local statusFadeIn = TweenService:Create(statusLabel, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        TextTransparency = 0
    })
    
    fadeIn:Play()
    task.wait(0.1)
    iconScaleIn:Play()
    task.wait(0.2)
    titleFadeIn:Play()
    discordFadeIn:Play()
    task.wait(0.1)
    statusFadeIn:Play()
    
    return screenGui
end

function LoadingScreen.startAnimations(icon, dots)
    task.spawn(function()
        local dotStates = {"", ".", "..", "..."}
        local index = 1
        while dots and dots.Parent do
            dots.Text = dotStates[index]
            index = index % 4 + 1
            task.wait(0.5)
        end
    end)
end

function LoadingScreen.updateStatus(text)
    if screenGui then
        local statusLabel = screenGui:FindFirstChild("Background"):FindFirstChild("Container"):FindFirstChild("Status")
        if statusLabel then
            statusLabel.Text = text
        end
    end
end

function LoadingScreen.destroy(callback)
    if not screenGui then 
        if callback then callback() end
        return 
    end
    
    local background = screenGui:FindFirstChild("Background")
    
    if background then
        local fadeOut = TweenService:Create(background, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
            BackgroundTransparency = 1
        })
        
        fadeOut:Play()
        task.wait(0.5)
    end
    
    screenGui:Destroy()
    screenGui = nil
    loadingFrame = nil
    iconLabel = nil
    
    if callback then
        callback()
    end
end

return LoadingScreen
