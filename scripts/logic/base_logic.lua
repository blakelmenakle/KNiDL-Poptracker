-- Takes a level and checks if the player has enough Star Rod Pieces to access the boss for that level.
function boss_access(level)
    local required_pieces = "star_rod_pieces_" .. level
    return Tracker:ProviderCountForCode("starrodpiece") >= Tracker:ProviderCountForCode(required_pieces)
end

-- Takes a level and checks if the player has unlocked the warp station to the level and has access to that level.
function warp_access(level)
    local warp_name = LEVEL_NAMES[level] .. "warpstationkey"
    local warp = Tracker:FindObjectForCode(warp_name)
    return warp.Active and level_access(level)
end

-- Takes a level and checks if the player has access to the level. Level 1 always returns true since you have access to it from the start.
-- If Warp Skips are off, it simply checks if you have access to the boss of the previous level.
-- If Warp Skips are on, it checks if you have access to both the Warp Station of the supplied level and Warp Access to a previous level.
function level_access(level)
    local warp_skips = Tracker:FindObjectForCode("warp_station_skips")
    local warp_name = LEVEL_NAMES[level] .. "warpstationkey"
    local warp = Tracker:FindObjectForCode(warp_name)
    if level == "l1" then
        return true
    elseif level == "l2" then
        if warp_skips.CurrentStage == 1 then
            return (warp_access("l1") and warp.Active) or boss_access("l1")
        else
            return boss_access("l1")
        end
    elseif level == "l3" then
        if warp_skips.CurrentStage == 1 then
            return ((warp_access("l1") or warp_access("l2")) and warp.Active) or boss_access("l2")
        else
            return boss_access("l2")
        end
    elseif level == "l4" then
        if warp_skips.CurrentStage == 1 then
            return ((warp_access("l1") or warp_access("l2") or warp_access("l3")) and warp.Active) or boss_access("l3")
        else
            return boss_access("l3")
        end
    elseif level == "l5" then
        if warp_skips.CurrentStage == 1 then
            return ((warp_access("l1") or warp_access("l2") or warp_access("l3") or warp_access("l4")) and warp.Active) or boss_access("l4")
        else
            return boss_access("l4")
        end
    elseif level == "l6" then
        if warp_skips.CurrentStage == 1 then
            return ((warp_access("l1") or warp_access("l2") or warp_access("l3") or warp_access("l4") or warp_access("l5")) and warp.Active) or boss_access("l5")
        else
            return boss_access("l5")
        end
    elseif level == "l7" then
        if warp_skips.CurrentStage == 1 then
            return ((warp_access("l1") or warp_access("l2") or warp_access("l3") or warp_access("l4") or warp_access("l5") or warp_access("l6")) and warp.Active) or boss_access("l6")
        else
            return boss_access("l6")
        end
    end
    return false
end

function stage_access(stage)
    local locks = Tracker:FindObjectForCode("lock_levels")
    local shuffle = Tracker:FindObjectForCode("level_shuffle")
    if shuffle.CurrentStage == 1 then
        if SHUFFLE_LEVEL_MAP == nil then
            stage_entrance = stage
        else
            stage_entrance = SHUFFLE_LEVEL_MAP[stage]
            -- print(string.format("Testing stage access with shuffle\n%s", stage_entrance))
        end
    else
        stage_entrance = stage
        -- print(string.format("Testing stage access without shuffle\n%s", stage_entrance))
    end
    if locks.CurrentStage == 1 then
        local stage_key = STAGE_KEYS[stage_entrance]
        if not Tracker:FindObjectForCode(stage_key).Active then
            return false
        end
    end
    local level = "l" .. string.sub(stage_entrance, 1, 1)
    return level_access(level)
end

function stage_shuffle_check(stage_entrance, actual_stage)
    local shuffle = Tracker:FindObjectForCode("level_shuffle")
    if shuffle.CurrentStage == 0 then
        return false
    elseif LEVEL_SHUFFLE_MAP == nil then
        return stage_entrance == actual_stage 
    end
    return LEVEL_SHUFFLE_MAP[stage_entrance] == actual_stage
end

-- Helper function for determining all enemies available in a particular level.
-- Takes a list of stages, and combines all the enemies from all the stages into one list.
-- Intended to help with stage shuffle if it is implemented in the future.
function unpack_multiple(...)
    local combined = {}
    local stages = {...}
    for _, stage in pairs(stages) do
        local enemies = STAGE_ENEMIES[stage]
        for _, enemy in pairs(enemies) do
            table.insert(combined, enemy)
        end
    end
    return table.unpack(combined)
end
