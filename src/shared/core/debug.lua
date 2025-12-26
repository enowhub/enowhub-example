local DEBUG_MODE = false

local LogService = game:GetService("LogService")
local suppressedErrors = {
    "Position is not a valid member",
    "Footsteps",
    "fireRenderStepEarlyFunctions",
    "UpdateVolumeMultiplier",
    "BOOTSTRAPPER"
}

local Debug = {}

function Debug.print(...)
    if DEBUG_MODE then
        print("[EnowHub]", ...)
    end
end

function Debug.setMode(enabled)
    DEBUG_MODE = enabled
    getgenv().EnowHubDebugMode = enabled
end

function Debug.getMode()
    return DEBUG_MODE
end

local function shouldSuppressLog(message)
    for _, pattern in ipairs(suppressedErrors) do
        if string.find(message, pattern) then
            return true
        end
    end
    return false
end

function Debug.initErrorSuppression()
    pcall(function()
        local oldWarn = warn
        warn = function(...)
            local message = table.concat({...}, " ")
            if not shouldSuppressLog(message) then
                oldWarn(...)
            end
        end
        getgenv().warn = warn
    end)

    pcall(function()
        LogService.MessageOut:Connect(function(message, messageType)
            if messageType == Enum.MessageType.MessageError or messageType == Enum.MessageType.MessageWarning then
                if shouldSuppressLog(message) then
                    return
                end
            end
        end)
    end)
end

return Debug
