local config = require('config.config-armour')

if not config.enable then return end

local isPolice = false

local function enforceArmorLimit()
    if not isPolice then
        local armor = GetPedArmour(cache.ped)
        if armor > config.MaxArmor then
            SetPedArmour(cache.ped, config.MaxArmor)
        end
    end
end

local function onJobUpdate(job)
    isPolice = job.name == 'police'
    enforceArmorLimit()
end

RegisterNetEvent('esx:playerLoaded', function(xPlayer)
    onJobUpdate(xPlayer.job)
end)

RegisterNetEvent('esx:setJob', function(job)
    onJobUpdate(job)
end)

CreateThread(function()
    while not ESX.IsPlayerLoaded() do Wait(100) end

    local data = ESX.GetPlayerData()
    if data and data.job then
        onJobUpdate(data.job)
    end
end)

CreateThread(function()
    while true do
        Wait(2000)
        enforceArmorLimit()
    end
end)
