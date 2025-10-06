local config = require("config.config-jobcenter")

if not config.enable then return end

local marker = lib.marker.new(
    {
        type = config.type,
        coords = config.location,
        color = config.color,
        width = 1.0,
        height = 1.0
    }
)

local blip = AddBlipForCoord(config.location.x, config.location.y, config.location.z)
SetBlipSprite(blip, config.blip.sprite)
SetBlipDisplay(blip, 4)
SetBlipScale(blip, config.blip.scale)
SetBlipColour(blip, config.blip.color)
SetBlipAsShortRange(blip, true)
BeginTextCommandSetBlipName("STRING")
AddTextComponentSubstringPlayerName(config.blip.name)
EndTextCommandSetBlipName(blip)

local point =
    lib.points.new(
    {
        coords = config.location,
        distance = 10.0
    }
)

lib.registerContext(
    {
        id = "jobcenter",
        title = "Job Center",
        options = (function()
            local options = {}
            for i, job in pairs(config.jobs) do
                options[i] = {
                    title = job.name,
                    description = job.description,
                    icon = job.icon,
                    onSelect = function()
                        lib.callback(
                            "jobcenter:setJob",
                            false,
                            function(success)
                                if success then
                                    if job.jobname ~= "unemployed" then
                                        TriggerEvent(
                                            "chat:addMessage",
                                            {
                                                color = {255, 99, 71},
                                                multiline = true,
                                                args = {  "[ ! ]: ^7Congrats! You have successfully chosen " .. job.name .. ". A blip of the work location has been added to your map."
                                                }
                                            }
                                        )
                                    end
                                else
                                    lib.notify(
                                        {
                                            title = "Job Center",
                                            description = "Failed to set job",
                                            type = "error"
                                        }
                                    )
                                end
                            end,
                            job.jobname
                        )
                    end
                }
            end
            return options
        end)()
    }
)

lib.registerContext(
    {
        id = "jobcenter_main",
        title = "Cityhall",
        options = {
            {
                title = "Open Job Center",
                description = "Browse and select available jobs",
                icon = "briefcase",
                onSelect = function()
                    lib.showContext("jobcenter")
                end
            },
            {
                title = "Purchase ID Card",
                description = "Purchase a identification card",
                icon = "id-card",
                onSelect = function()
                    TriggerEvent("cs:identification:openUI")
                end
            },
            {
                title = "Buy Vehicle Contract",
                description = "Purchase a vehicle contract for $100",
                icon = "file-contract",
                onSelect = function()
                    lib.showContext("contract_confirmation")
                end
            }
        }
    }
)

lib.registerContext(
    {
        id = "contract_confirmation",
        title = "Buy Vehicle Contract",
        options = {
            {
                title = "Yes",
                description = "Purchase contract for $100",
                icon = "check",
                onSelect = function()
                    lib.callback(
                        "jobcenter:buyContract",
                        false,
                        function(success)
                            if success then
                                lib.notify(
                                    {
                                        title = "Vehicle Contract",
                                        description = "Contract purchased successfully!",
                                        type = "success"
                                    }
                                )
                            else
                                lib.notify(
                                    {
                                        title = "Vehicle Contract",
                                        description = "Failed to purchase contract. Check if you have enough money.",
                                        type = "error"
                                    }
                                )
                            end
                        end
                    )
                end
            },
            {
                title = "No",
                description = "Cancel purchase",
                icon = "times",
                onSelect = function()
                    lib.hideContext()
                end
            }
        }
    }
)

function point:nearby()
    marker:draw()

    if self.currentDistance < 2.0 then
        if not lib.isTextUIOpen() then
            lib.showTextUI(
                "Press [E] to open the City Hall",
                {
                    icon = "briefcase"
                }
            )
        end

        if IsControlJustPressed(0, 38) then
            lib.showContext("jobcenter_main")
        end
    else
        if lib.isTextUIOpen() then
            lib.hideTextUI()
        end
    end
end
