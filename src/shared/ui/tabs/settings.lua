--[[
    Generic Settings Tab Template
    Handles SaveManager, InterfaceManager, and config reset functionality
]]

return function(Tab, Fluent, Window, SaveManager, InterfaceManager, Config, folderName)
    folderName = folderName or "EnowHub/Default"
    
    Tab:AddParagraph({
        Title = "Configuration",
        Content = "Your settings are automatically saved"
    })
    
    -- Reset Settings Button
    if Config and Config.reset then
        Tab:AddButton({
            Title = "Reset All Settings",
            Description = "Reset all settings to default values",
            Callback = function()
                Window:Dialog({
                    Title = "Reset Settings",
                    Content = "Are you sure you want to reset all settings to default?",
                    Buttons = {
                        {
                            Title = "Confirm",
                            Callback = function()
                                Config.reset()
                                Fluent:Notify({
                                    Title = "Settings",
                                    Content = "All settings reset! Please reload the script.",
                                    Duration = 5
                                })
                            end
                        },
                        {
                            Title = "Cancel",
                            Callback = function()
                                Fluent:Notify({
                                    Title = "Settings",
                                    Content = "Reset cancelled",
                                    Duration = 2
                                })
                            end
                        }
                    }
                })
            end
        })
    end
    
    -- Setup SaveManager and InterfaceManager
    SaveManager:SetLibrary(Fluent)
    InterfaceManager:SetLibrary(Fluent)
    
    SaveManager:IgnoreThemeSettings()
    SaveManager:SetIgnoreIndexes({})
    
    InterfaceManager:SetFolder("EnowHub")
    SaveManager:SetFolder(folderName)
    
    InterfaceManager:BuildInterfaceSection(Tab)
    SaveManager:BuildConfigSection(Tab)
end
