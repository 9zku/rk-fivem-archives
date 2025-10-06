local config = require("config.config-shotRagdoll")

if not config.enable then return end

local BONES = {
    [11816] = true,  -- Pelvis
    [58271] = true,  -- SKEL_L_Thigh
    [63931] = true,  -- SKEL_L_Calf
    [14201] = true,  -- SKEL_L_Foot
    [2108] = true,   -- SKEL_L_Toe0
    [65245] = true,  -- IK_L_Foot
    [57717] = true,  -- PH_L_Foot
    [46078] = true,  -- MH_L_Knee
    [51826] = true,  -- SKEL_R_Thigh
    [36864] = true,  -- SKEL_R_Calf
    [52301] = true,  -- SKEL_R_Foot
    [20781] = true,  -- SKEL_R_Toe0
    [35502] = true,  -- IK_R_Foot
    [24806] = true,  -- PH_R_Foot
    [16335] = true,  -- MH_R_Knee
    [23639] = true,  -- RB_L_ThighRoll
    [6442] = true    -- RB_R_ThighRoll
}

local lastRagdollTime = 0

function Bool(val)
    return val == 1 or val == true
end

function Disarm(ped)
    if IsEntityDead(ped) then return false end

    local hit, bone = GetPedLastDamageBone(ped)
    hit = Bool(hit)

    if hit and BONES[bone] then
        local now = GetGameTimer()
        if now - lastRagdollTime > config.cooldown then
            if math.random() <= config.chance then
                SetPedCanRagdoll(ped, true)
                SetPedToRagdoll(ped, 5000, 5000, 0, false, false, false)
                lastRagdollTime = now
                return true
            end
        end
    end

    return false
end

CreateThread(function()
    while true do
        Wait(0)
        local ped = cache.ped

        if HasEntityBeenDamagedByAnyPed(ped) then
            Disarm(ped)
            ClearEntityLastDamageEntity(ped)
        end
    end
end)
