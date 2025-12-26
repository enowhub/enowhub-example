--[[
    Generic Home Tab Template
    Provides welcome message, version info, and player profile information
]]

return function(Tab, Fluent, config)
    config = config or {}
    
    local LocalPlayer = game:GetService("Players").LocalPlayer
    
    -- Welcome Section
    local WelcomeSection = Tab:AddDropdownSection(config.welcomeSectionTitle or "EnowHub")
    
    WelcomeSection:AddParagraph({
        Title = config.welcomeTitle or "Welcome to EnowHub",
        Content = config.welcomeContent or "This script is still in development. Please report bugs to our Discord server."
    })
    
    WelcomeSection:AddParagraph({
        Title = config.versionTitle or "Version Information",
        Content = config.versionContent or "Version: 1.0\nDeveloper: enowdev\nStatus: Active"
    })
    
    -- Discord Button (optional)
    if config.discordLink then
        WelcomeSection:AddButton({
            Title = config.discordButtonTitle or "Join Discord Server",
            Description = config.discordButtonDesc or "Click to copy Discord invite link",
            Callback = function()
                if setclipboard then
                    setclipboard(config.discordLink)
                    Fluent:Notify({
                        Title = "Discord",
                        Content = "Discord link copied to clipboard!",
                        Duration = 3
                    })
                end
            end
        })
    end
    
    -- Profile Section
    local ProfileSection = Tab:AddDropdownSection(config.profileSectionTitle or "Profile")
    
    ProfileSection:AddButton({
        Title = "Copy Username: " .. LocalPlayer.Name,
        Description = "Copy your Roblox username",
        Callback = function()
            if setclipboard then
                setclipboard(LocalPlayer.Name)
                Fluent:Notify({
                    Title = "Copied",
                    Content = "Username copied to clipboard!",
                    Duration = 2
                })
            end
        end
    })
    
    ProfileSection:AddButton({
        Title = "Copy User ID: " .. tostring(LocalPlayer.UserId),
        Description = "Copy your Roblox User ID",
        Callback = function()
            if setclipboard then
                setclipboard(tostring(LocalPlayer.UserId))
                Fluent:Notify({
                    Title = "Copied",
                    Content = "User ID copied to clipboard!",
                    Duration = 2
                })
            end
        end
    })
    
    ProfileSection:AddButton({
        Title = "Copy Place ID: " .. tostring(game.PlaceId),
        Description = "Copy current game Place ID",
        Callback = function()
            if setclipboard then
                setclipboard(tostring(game.PlaceId))
                Fluent:Notify({
                    Title = "Copied",
                    Content = "Place ID copied to clipboard!",
                    Duration = 2
                })
            end
        end
    })
    
    ProfileSection:AddButton({
        Title = "Copy Job ID",
        Description = "Copy current server Job ID",
        Callback = function()
            if setclipboard then
                setclipboard(game.JobId)
                Fluent:Notify({
                    Title = "Copied",
                    Content = "Job ID copied to clipboard!",
                    Duration = 2
                })
            end
        end
    })
    
    ProfileSection.Close()
end
