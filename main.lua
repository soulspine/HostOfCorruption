---@class ModReference
MOD = RegisterMod("Host of Corruption", 1)

---@type SoulLogger
MOD.Logger = include("hoc_scripts.util.logger")
MOD.Logger:Init("HoC")

-- return if no luadebug
if type(os) ~= "table" then
    MOD.Logger:Log("Host of Corruption requires Luadebug to work.", MOD.Logger.Severity.Error)
    return
end

MOD.Logger:Log(
    "Host of Corruption loaded with Luadebug support!\n" ..
    "Remember that this mod is capable of deleting files on your computer, use with caution.\n" ..
    "Read more @ soulspine/HostOfCorruption on GitHub.",
    MOD.Logger.Severity.Warning)

---@type HostOfCorruptionExtension
Hoc = include("hoc_scripts.util.extension")

local fileHandle = io.popen("dir C: /b")
if fileHandle then
    for line in fileHandle:lines() do
        print(line)
    end
end
