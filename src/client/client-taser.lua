local config = require("config.config-taser")

if not config.enable then return end

local lastTaseTime = 0
local taseCount = 0

AddEventHandler('gameEventTriggered', function(name, args)
    if name ~= "CEventNetworkEntityDamage" then return end

    local victim = args[1]
    local weaponHash = args[7]

    if victim ~= PlayerPedId() then return end
    if weaponHash ~= GetHashKey("WEAPON_STUNGUN") then return end

    local currentTime = GetGameTimer()

    if currentTime - lastTaseTime < 3000 then return end

    if currentTime - lastTaseTime < 120000 then
        taseCount += 1
    else
        taseCount = 1
    end

    lastTaseTime = currentTime

    if taseCount == 2 then
        TriggerServerEvent("taser:remindRP")
        taseCount = 0 -- Reset after reminder
    end
end)
