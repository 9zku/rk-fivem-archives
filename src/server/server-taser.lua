local config = require("config.config-taser")

if not config.enable then return end

RegisterNetEvent(
    "taser:remindRP",
    function()
        local src = source
        TriggerClientEvent(
            "chat:addMessage",
            src,
            {
                color = {255, 99, 71},
                args = {
                    "[ ! ]: You’ve been tased multiple times recently. Please remember to roleplay the effects (e.g. spasms, disorientation, muscle pain.)"
                }
            }
        )
    end
)
