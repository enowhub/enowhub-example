--[[
    Game1 - Main Entry Point
    
    This is the main file that will be loaded first.
    This file handles initialization and loading of all modules.
]]

local Game1 = {
    Name = "Game1 Script Hub",
    Version = "1.0.0",
    Author = "EnowHub"
}

-- Load configuration
local Config = Utils.config

-- Initialize UI
function Game1:Initialize()
    print("[Game1] Initializing...")
    
    -- Load Fluent UI library
    print("[Game1] Loading UI library...")
    local UILibs = Shared.UI.fluent.load()
    local Fluent = UILibs.Fluent
    local SaveManager = UILibs.SaveManager
    local InterfaceManager = UILibs.InterfaceManager
    
    -- Create window
    print("[Game1] Creating window...")
    local Window = Shared.UI.window.create(Fluent, {
        Title = "Game1 Script Hub",
        SubTitle = "by EnowHub",
        TabWidth = 140,
        Size = UDim2.fromOffset(480, 400),
        Acrylic = true,
        Theme = "Dark",
        MinimizeKey = Enum.KeyCode.G
    })
    
    -- Setup responsive window
    Shared.UI.window.setupResponsive(Window)
    
    -- Create tabs container
    local TabsUI = {
        Main = Window:AddTab({ Title = "Main", Icon = "home" }),
        Farm = Window:AddTab({ Title = "Farm", Icon = "sprout" }),
        Combat = Window:AddTab({ Title = "Combat", Icon = "sword" }),
        Teleport = Window:AddTab({ Title = "Teleport", Icon = "map-pin" }),
        Settings = Window:AddTab({ Title = "Settings", Icon = "settings" })
    }
    
    -- Setup tabs
    print("[Game1] Setting up tabs...")
    Tabs.main:Create(TabsUI.Main)
    Tabs.farm:Create(TabsUI.Farm, Functions)
    Tabs.combat:Create(TabsUI.Combat, Functions)
    Tabs.teleport:Create(TabsUI.Teleport, Functions)
    Tabs.settings:Create(TabsUI.Settings, Config)
    
    -- Setup SaveManager
    SaveManager:SetLibrary(Fluent)
    SaveManager:SetFolder("EnowHub/Game1")
    SaveManager:BuildConfigSection(TabsUI.Settings)
    SaveManager:LoadAutoloadConfig()
    
    -- Setup InterfaceManager
    InterfaceManager:SetLibrary(Fluent)
    InterfaceManager:SetFolder("EnowHub")
    InterfaceManager:BuildInterfaceSection(TabsUI.Settings)
    
    -- Create floating button
    Shared.UI.floatingbutton.create(Window, Config)
    
    -- Show window
    Shared.UI.window.show(Window)
    
    print("[Game1] Initialized successfully!")
end

-- Cleanup on script unload
function Game1:Cleanup()
    print("[Game1] Cleaning up...")
    
    -- Stop all functions
    if Functions.farm then Functions.farm:Stop() end
    if Functions.combat then Functions.combat:DisableAutoAttack() end
    if Functions.collect then Functions.collect:Stop() end
    
    -- Destroy floating button
    Shared.UI.floatingbutton.destroy()
    
    print("[Game1] Cleanup complete!")
end

-- Auto-initialize
Game1:Initialize()

return Game1
