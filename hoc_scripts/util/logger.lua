---@class SoulLogger
local logger = {
    ---@enum SoulLoggerSeverity
    Severity = {
        Information = "INFO",
        Warning = "WARN",
        Error = "ERROR",
    }
}

Internals = {
    Initialized = false,
    ModName = "DefaultModname",
    Luadebug = type(os) == "table",
}

---@param name string
function logger:Init(name)
    if Internals.Initialized then
        print("[SoulLogger] Logger already initialized. Ignoring subsequent initialization.")
        return
    end
    Internals.ModName = name
    Internals.Initialized = true
end

---@param message string
---@param severity? SoulLoggerSeverity defaults to Information
function logger:Log(message, severity)
    if not Internals.Initialized then
        print("[SoulLogger] Logger not initialized. Call Logger:Init(name) before logging.")
        return
    end

    severity = severity or logger.Severity.Information

    --- modname + severity
    local logMessage = string.format(string.format("[%s][%s]", Internals.ModName, severity))

    -- time if luadebug
    if (Internals.Luadebug) then
        logMessage = logMessage .. string.format("[%s]", os.date("%H:%M:%S"))
    end

    logMessage = logMessage .. " " .. message

    print(logMessage)
    Isaac.DebugString(logMessage)
end

return logger
