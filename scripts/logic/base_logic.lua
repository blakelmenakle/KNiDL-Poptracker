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
function level_access(level_num)
    local level = tonumber(level_num)
    local warp_skips = Tracker:FindObjectForCode("warp_station_skips")
    local warp_name = LEVEL_NAMES[level] .. "warpstationkey"
    local warp = Tracker:FindObjectForCode(warp_name)
    if level == 1 then
        return true
    elseif boss_access(level - 1) then
        return true
    elseif warp_skips.CurrentStage == 1 and warp.Active then
        for prev_level = 1, level-1 do
            if warp_access(prev_level) then
                return true
            end
        end
    end
    return false
end

-- Takes a stage and checks if the player has access to the stage by finding the stage entrance and confirming access to the level it resides in.
-- If Level Shuffle is on, it checks for the stage entrance using the map pulled from slot data (defaulting to the vanilla entrance if the slot data map is not found).
-- If Level Locks are on, it returns false if the level entrance's key has not been found.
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
    local level = tonumber(string.sub(stage_entrance, 1, 1))
    return level_access(level)
end

-- Overly complicated function used to see if a stage is out of logic when Kracko Requires Hi-Jump is active.
-- If Kracko logic is active and Hi-Jump is not found, it checks if the stage entrance is either Kracko itself or exists in levels 5+.
-- Currently using #-a shorthand for non numeric stage levels as a shortcut; will need updating if other stages get shuffled in the future.
-- If the stage is in level 6 or 7 and warp skips are on, checks if you can warp to level 5 or 6 instead to get around Kracko.
function kracko_logic(stage)
    local kracko = Tracker:FindObjectForCode("kracko_requires_hijump")
    local jump = Tracker:FindObjectForCode("hi_jump")
    if kracko.CurrentStage == 0 or jump.Active then
        return true
    end
    if stage == "kracko" then
        return false
    end
    local shuffle = Tracker:FindObjectForCode("level_shuffle")
    local stage_number = string.sub(stage, 3, 3)
    if stage_number == "a" then
        stage_entrance = stage
    elseif shuffle.CurrentStage == 1 then
        if SHUFFLE_LEVEL_MAP == nil then
            stage_entrance = stage
        else
            stage_entrance = SHUFFLE_LEVEL_MAP[stage]
        end
    else
        stage_entrance = stage
    end
    local level = tonumber(string.sub(stage_entrance, 1, 1))
    if level < 5 then
        return true
    end
    local warp_skips = Tracker:FindObjectForCode("warp_station_skips")
    local warp_name = LEVEL_NAMES[level] .. "warpstationkey"
    local warp = Tracker:FindObjectForCode(warp_name)
    local warp_late = false
    if (level > 5 and warp_access(5)) or (level == 7 and warp_access(6)) then
        warp_late = true
    end
    if warp_skips.CurrentStage == 1 then
        if warp.Active or warp_late then
            return (warp_access(1) or warp_access(2) or warp_access(3) or warp_access(4))
        end
    end
    return false
end

-- Helper function for displaying stages on the Stage Select maps.
function stage_shuffle_check(stage_entrance, actual_stage)
    local shuffle = Tracker:FindObjectForCode("level_shuffle")
    if shuffle.CurrentStage == 0 then
        return false
    elseif LEVEL_SHUFFLE_MAP == nil then
        return stage_entrance == actual_stage 
    end
    return LEVEL_SHUFFLE_MAP[stage_entrance] == actual_stage
end
