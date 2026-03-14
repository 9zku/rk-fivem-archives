local config = require("config.config-rentals")

if not config.enable then return end

lib.callback.register(
    "rentals:spawnVehicle",
    function(source, vehicleModel, price)
        local xPlayer = ESX.GetPlayerFromId(source)

        if not xPlayer then
            return false
        end

        local playerCoords = GetEntityCoords(GetPlayerPed(source))
        local distance = #(playerCoords - vec3(config.pedLocation.x, config.pedLocation.y, config.pedLocation.z))

        if distance > 10.0 then
            return false
        end

        local success = exports.ox_inventory:RemoveItem(source, "money", price)

        if not success then
            return false
        end

        ESX.OneSync.SpawnVehicle(
            vehicleModel,
            vector3(config.spawnLocation.x, config.spawnLocation.y, config.spawnLocation.z),
            config.spawnLocation.w,
            {},
            function(networkId)
                local vehicle = NetworkGetEntityFromNetworkId(networkId)
                if vehicle then
                    SetPedIntoVehicle(GetPlayerPed(source), vehicle, -1)
                end
            end
        )

        return true
    end
)
