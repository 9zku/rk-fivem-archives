local config = require("config.config-jobcenter")

if not config.enable then return end

local validJobs = {}

for _, job in pairs(config.jobs) do
    validJobs[job.jobname] = true
end

lib.callback.register(
    "jobcenter:setJob",
    function(source, jobName)
        local xPlayer = ESX.GetPlayerFromId(source)

        if not xPlayer then
            return false
        end

        if not validJobs[jobName] then
            return false
        end

        local playerCoords = GetEntityCoords(GetPlayerPed(source))
        local distance = #(playerCoords - config.location)

        if distance > 10.0 then
            return false
        end

        xPlayer.setJob(jobName, 0)
        return true
    end
)

lib.callback.register(
    "jobcenter:buyContract",
    function(source)
        local xPlayer = ESX.GetPlayerFromId(source)

        if not xPlayer then
            return false
        end

        local playerCoords = GetEntityCoords(GetPlayerPed(source))
        local distance = #(playerCoords - config.location)

        if distance > 10.0 then
            return false
        end

        local canCarry = exports.ox_inventory:CanCarryItem(source, "contract", 1)

        if not canCarry then
            return false
        end

        local moneyRemoved = exports.ox_inventory:RemoveItem(source, "money", 100)

        if not moneyRemoved then
            return false
        end

        local success = exports.ox_inventory:AddItem(source, "contract", 1)

        return success
    end
)
