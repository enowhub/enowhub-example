--[[
    Window Management Module
    Handles responsive window creation and viewport management for Fluent UI
]]

local Window = {}

function Window.getResponsiveSize()
    local Camera = workspace.CurrentCamera
    local ViewportSize = Camera.ViewportSize
    
    local baseWidth = 480
    local baseHeight = 400
    local maxWidth = ViewportSize.X * 0.75
    local maxHeight = ViewportSize.Y * 0.75
    
    local width = math.min(baseWidth, maxWidth)
    local height = math.min(baseHeight, maxHeight)
    
    local tabWidth = 140
    if width < 450 then
        tabWidth = 120
    elseif width < 350 then
        tabWidth = 100
    end
    
    return {
        size = UDim2.fromOffset(width, height),
        tabWidth = tabWidth
    }
end

function Window.create(Fluent, config)
    local windowConfig = Window.getResponsiveSize()
    
    local defaultConfig = {
        Title = config.Title or "EnowHub",
        SubTitle = config.SubTitle or "V1.0",
        TabWidth = windowConfig.tabWidth,
        Size = windowConfig.size,
        Acrylic = config.Acrylic ~= nil and config.Acrylic or true,
        Theme = config.Theme or "Dark",
        MinimizeKey = config.MinimizeKey or Enum.KeyCode.G
    }
    
    local window = Fluent:CreateWindow(defaultConfig)
    
    if window and window.Root then
        window.Root.Visible = false
    end
    
    return window
end

function Window.setupResponsive(window)
    local function updateWindowSize()
        local newConfig = Window.getResponsiveSize()
        if window and window.Root then
            window.Root.Size = newConfig.size
        end
    end
    
    local lastViewportSize = workspace.CurrentCamera.ViewportSize
    workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(function()
        local currentSize = workspace.CurrentCamera.ViewportSize
        if currentSize ~= lastViewportSize then
            lastViewportSize = currentSize
            task.wait(0.1)
            updateWindowSize()
        end
    end)
end

function Window.show(window)
    if window and window.Root then
        window.Root.Visible = true
    end
end

function Window.hide(window)
    if window and window.Root then
        window.Root.Visible = false
    end
end

return Window
