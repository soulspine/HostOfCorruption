---@class HostOfCorruptionExtension
local hoc = {}

--- Returns the current working directory.
---@return string
function hoc:pwd()
    return io.popen("cd"):read('*l')
end

function hoc:modpath()
    return debug.getinfo(1, "S").source:sub(2):match("(.*/)")
end

return hoc
