local config = require("config.config-rentals")

if not config.enable then return end

local target = exports.ox_target

lib.requestModel(config.pedModel)

local ped =
    CreatePed(
    4,
    config.pedModel,
    config.pedLocation.x,
    config.pedLocation.y,
    config.pedLocation.z - 1.0,
    config.pedLocation.w,
    false,
    true
)
SetEntityHeading(ped, config.pedLocation.w)
FreezeEntityPosition(ped, true)
SetEntityInvincible(ped, true)
SetBlockingOfNonTemporaryEvents(ped, true)

local blip = AddBlipForCoord(config.pedLocation.x, config.pedLocation.y, config.pedLocation.z)
SetBlipSprite(blip, config.blip.sprite)
SetBlipDisplay(blip, 4)
SetBlipScale(blip, config.blip.scale)
SetBlipColour(blip, config.blip.color)
SetBlipAsShortRange(blip, true)
BeginTextCommandSetBlipName("STRING")
AddTextComponentSubstringPlayerName(config.blip.name)
EndTextCommandSetBlipName(blip)

lib.registerContext(
    {
        id = "rentals",
        title = "Vehicle Rentals",
        options = (function()
            local options = {}
            for i, vehicle in pairs(config.rentals) do
                options[i] = {
                    title = vehicle.name,
                    description = "$" .. vehicle.price,
                    icon = "car",
                    onSelect = function()
                        lib.callback(
                            "rentals:spawnVehicle",
                            false,
                            function(success)
                                if success then
                                    lib.notify(
                                        {
                                            title = "Vehicle Rentals",
                                            description = "Vehicle rented successfully!",
                                            type = "success"
                                        }
                                    )
                                else
                                    lib.notify(
                                        {
                                            title = "Vehicle Rentals",
                                            description = "Failed to rent vehicle. Check if you have enough money.",
                                            type = "error"
                                        }
                                    )
                                end
                            end,
                            vehicle.model,
                            vehicle.price
                        )
                    end
                }
            end
            return options
        end)()
    }
)

target:addLocalEntity(
    ped,
    {
        {
            name = "rentals_ped",
            icon = "fas fa-car",
            label = "Rent a Vehicle",
            distance = 2.0,
            onSelect = function()
                lib.showContext("rentals")
            end
        }
    }
)
