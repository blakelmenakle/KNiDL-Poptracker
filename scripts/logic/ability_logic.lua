-- Takes a list of abilities and returns true if the player has received one of the abilities and has access to a level with an enemy with said ability
function has_ability(...)
    local ability_list = { ... }
    for _, ability_name in pairs(ability_list) do 
        local ability = Tracker:FindObjectForCode(ability_name)
        if ability.Active then
            for i = 1, 7 do
                if i == 1 then
                    last_stage = 4
                elseif i == 2 then
                    last_stage = 5
                else
                    last_stage = 6
                end
                for j = 1, last_stage do
                    local current_stage = i .. "-" .. j
                    local enemy_list = STAGE_ENEMIES[current_stage]
                    -- print(string.format("Testing stage enemy list in ability\n%s", DumpTable(enemy_list)))
                    -- print(string.format("The current stage is\n%s", current_stage))
                    if stage_access(current_stage) and enemy_ability(ability_name, table.unpack(enemy_list)) then
                        -- print(string.format("Successful stage!\n%s", current_stage))
                        return true
                    end
                end
            end
            if arena_enemy(ability_name) then
                return true
            elseif museum_enemy(ability_name) then
                return true
            end
        end
    end
    return false
end

-- Takes a stage and returns true if the player has unlocked the UFO ability and an enemy gives the UFO ability before the point that it is needed in the level
-- Intended for enemy ability shuffed; if enemy abilities are not shuffled, vanilla is accepted in lieu of a stage
function can_use_ufo(stage)
    local ability = Tracker:FindObjectForCode("ufo")
    if ability.Active then
        if enemy_ability("ufo", table.unpack(UFO_ENEMY_STAGE_LOGIC[stage])) then
            return true
        end
    end
    return false
end

-- Checks if the player can destroy metal blocks
function destroy_metal()
    return has_ability("burning", "hammer", "wheel")
end

-- Checks if the player can light fuses. Crash is handled separatedly as it is only in Advance Logic.
function light_fuse()
    return has_ability("burning", "fire", "laser")
end

-- Checks is the player can pound stakes.
function pound_stake()
    return has_ability("hammer", "stone")
end

-- Resets all enemy abilities to their default non-randomized ability in the tracker.
function ability_reset()
	if Tracker:FindObjectForCode("reset_abilities").CurrentStage == 1 then
		local enemy_list = ALL_ENEMIES
		for _, enemy in ipairs(enemy_list) do
            local ability = DEFAULT_ABILITIES[enemy]
			Tracker:FindObjectForCode(enemy).CurrentStage = ABILITY_LOOKUP[ability]
		end
    Tracker:FindObjectForCode("reset_abilities").CurrentStage = 0
	end
end

-- Clears all enemy abilities and sets them to ? in the tracker. For use with enemy ability shuffle.
function ability_clear()
	if Tracker:FindObjectForCode("clear_abilities").CurrentStage == 1 then
		local enemy_list = ALL_ENEMIES
		for _, enemy in ipairs(enemy_list) do
			Tracker:FindObjectForCode(enemy).CurrentStage = 25
		end
    Tracker:FindObjectForCode("clear_abilities").CurrentStage = 0
	end
end

-- Fills in all enemy abilities with their randomized ability. For use with enemy ability shuffle.
function ability_fill()
	if Tracker:FindObjectForCode("fill_abilities").CurrentStage == 1 then
        if ENEMY_ABILITY_MAP == nil then
            local enemy_list = ALL_ENEMIES
            for _, enemy in ipairs(enemy_list) do
                local ability = DEFAULT_ABILITIES[enemy]
                Tracker:FindObjectForCode(enemy).CurrentStage = ABILITY_LOOKUP[ability]
            end
        else
		    local enemy_list = ALL_ENEMIES
            for _, enemy in ipairs(enemy_list) do
                local ability = ENEMY_ABILITY_MAP[enemy]
                Tracker:FindObjectForCode(enemy).CurrentStage = ABILITY_LOOKUP[ability]
            end
        end
    Tracker:FindObjectForCode("fill_abilities").CurrentStage = 0
	end
end

-- Fills in all enemies with their randomized ability. For use with enemy ability shuffle.
function unlock_ability_fill()
    if ABILITY_ENEMY_MAP ~= nil then
        if Tracker:FindObjectForCode("fill_unlocked_abilities").CurrentStage == 1 then
            for _, ability_name in ipairs(ALL_ABILITIES) do
                autofill_unlock_ability_fill(ability_name)
            end
        end
    end
    Tracker:FindObjectForCode("fill_unlocked_abilities").CurrentStage = 0
end

-- Fills in all enemy with a specific ability. For use with enemy ability shuffle and autofill.
function autofill_unlock_ability_fill(ability_name)
    local ability = Tracker:FindObjectForCode(ability_name)
    if ability.Active then
        local enemy_list = ABILITY_ENEMY_MAP[ability_name]
        for _, enemy in ipairs(enemy_list) do
            Tracker:FindObjectForCode(enemy).CurrentStage = ABILITY_LOOKUP[ability_name]
        end
    end
end

