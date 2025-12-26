local FloatingButton = {}

local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

function FloatingButton.create(Window, Config)
    local Players = game:GetService("Players")
    local LocalPlayer = Players.LocalPlayer
    local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
    
    local FloatingGui = Instance.new("ScreenGui")
    FloatingGui.Name = "EnowHubFloatingButton"
    FloatingGui.ResetOnSpawn = false
    FloatingGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    
    local ButtonContainer = Instance.new("Frame")
    ButtonContainer.Name = "ButtonContainer"
    ButtonContainer.Size = UDim2.fromOffset(60, 60)
    
    if Config.data.floatingButtonPosition then
        ButtonContainer.Position = UDim2.new(
            Config.data.floatingButtonPosition.X.Scale,
            Config.data.floatingButtonPosition.X.Offset,
            Config.data.floatingButtonPosition.Y.Scale,
            Config.data.floatingButtonPosition.Y.Offset
        )
    else
        ButtonContainer.Position = UDim2.new(0, 10, 0.5, -30)
    end
    
    ButtonContainer.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    ButtonContainer.BorderSizePixel = 0
    ButtonContainer.Active = true
    ButtonContainer.Parent = FloatingGui

    local Corner = Instance.new("UICorner")
    Corner.CornerRadius = UDim.new(0, 12)
    Corner.Parent = ButtonContainer
    
    local Stroke = Instance.new("UIStroke")
    Stroke.Color = Color3.fromRGB(100, 100, 100)
    Stroke.Thickness = 2
    Stroke.Parent = ButtonContainer
    
    local Icon = Instance.new("ImageLabel")
    Icon.Name = "Icon"
    Icon.Size = UDim2.fromScale(0.8, 0.8)
    Icon.Position = UDim2.fromScale(0.1, 0.1)
    Icon.BackgroundTransparency = 1
    Icon.Image = "rbxassetid://103844172237114"
    Icon.ScaleType = Enum.ScaleType.Fit
    Icon.Parent = ButtonContainer
    
    local Button = Instance.new("TextButton")
    Button.Name = "ClickButton"
    Button.Size = UDim2.fromScale(1, 1)
    Button.Position = UDim2.fromScale(0, 0)
    Button.BackgroundTransparency = 1
    Button.Text = ""
    Button.Parent = ButtonContainer
    
    local dragging = false
    local hasMoved = false
    local dragStart
    local startPos
    
    Button.MouseButton1Down:Connect(function()
        dragging = true
        hasMoved = false
        dragStart = UserInputService:GetMouseLocation()
        startPos = ButtonContainer.Position
    end)
    
    Button.MouseButton1Up:Connect(function()
        if dragging then
            dragging = false
            
            if hasMoved then
                Config.data.floatingButtonPosition = {
                    X = { Scale = ButtonContainer.Position.X.Scale, Offset = ButtonContainer.Position.X.Offset },
                    Y = { Scale = ButtonContainer.Position.Y.Scale, Offset = ButtonContainer.Position.Y.Offset }
                }
                Config.save()
            else
                Window:Minimize()
            end
        end
    end)
    
    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 and dragging then
            dragging = false
            
            if hasMoved then
                Config.data.floatingButtonPosition = {
                    X = { Scale = ButtonContainer.Position.X.Scale, Offset = ButtonContainer.Position.X.Offset },
                    Y = { Scale = ButtonContainer.Position.Y.Scale, Offset = ButtonContainer.Position.Y.Offset }
                }
                Config.save()
            end
        end
    end)
    
    UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement) then
            local mousePos = UserInputService:GetMouseLocation()
            local delta = mousePos - dragStart
            
            if math.abs(delta.X) > 5 or math.abs(delta.Y) > 5 then
                hasMoved = true
            end
            
            local newX = startPos.X.Offset + delta.X
            local newY = startPos.Y.Offset + delta.Y
            
            ButtonContainer.Position = UDim2.new(
                startPos.X.Scale,
                newX,
                startPos.Y.Scale,
                newY
            )
        end
    end)
    
    Button.MouseEnter:Connect(function()
        ButtonContainer.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
    end)
    
    Button.MouseLeave:Connect(function()
        ButtonContainer.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    end)
    
    FloatingGui.Parent = PlayerGui
    
    FloatingGui.Enabled = Window.Minimized or false
    
    local function updateButtonVisibility()
        FloatingGui.Enabled = Window.Minimized
    end
    
    local windowConnection
    if Window.Root then
        windowConnection = Window.Root:GetPropertyChangedSignal("Visible"):Connect(function()
            updateButtonVisibility()
        end)
        
        getgenv().EnowHubFloatingButtonConnection = windowConnection
    end
    
    return FloatingGui
end

function FloatingButton.destroy()
    local Players = game:GetService("Players")
    local LocalPlayer = Players.LocalPlayer
    local PlayerGui = LocalPlayer:FindFirstChild("PlayerGui")
    
    if PlayerGui then
        local floatingGui = PlayerGui:FindFirstChild("EnowHubFloatingButton")
        if floatingGui then
            floatingGui:Destroy()
        end
    end
    
    if getgenv().EnowHubFloatingButtonConnection then
        getgenv().EnowHubFloatingButtonConnection:Disconnect()
        getgenv().EnowHubFloatingButtonConnection = nil
    end
end

return FloatingButton
