-- Takes an ability and a list of enemies. Returns true if any enemy in the list gives that ability.
function enemy_ability(ability_name, ...)
    local enemy_list = { ... }
    local ability = ABILITY_LOOKUP[ability_name]
    for _, enemy_name in pairs(enemy_list) do 
        local enemy = Tracker:FindObjectForCode(enemy_name)
        if enemy.CurrentStage == ability then
            return true
        end
    end
    return false
end

-- Takes an enemy and checks if that enemy's ability is unlocked. 
-- Always returns true if the enemy's ability is None or ?
function enemy_ability_check(enemy)
    local ability_number = Tracker:FindObjectForCode(enemy).CurrentStage
    if ability_number == 25 or ability_number == 0 then
        return true
    end
    local ability = ABILITY_CHECK[ability_number]
    return Tracker:FindObjectForCode(ability).Active
end

-- Helper function to hide enemy locations on the poptracker if the enemy has no ability.
function show_no_ability_check(enemy)
    local ability_number = Tracker:FindObjectForCode(enemy).CurrentStage
    local ability_enemy = Tracker:FindObjectForCode("no_ability_enemies").CurrentStage
    if ability_number == 0 and ability_enemy < 2 then
        return false
    end
    if ability_number == 25 and ability_enemy == 0 then
        return false
    end
    return true
end

-- Takes an ability and a stage, returns true if any enemy in the stage has that ability.
function stage_ability(ability_name, stage)
    local enemy_list = STAGE_ENEMIES[stage]
    local ability = ABILITY_LOOKUP[ability_name]
    for _, enemy_name in pairs(enemy_list) do 
        local enemy = Tracker:FindObjectForCode(enemy_name)
        if enemy.CurrentStage == ability then
            return true
        end
    end
    return false
end

-- Takes an ability and returns true if the player has access to an Arena level that contains said ability.
-- NOTE: Will need to be updated if stage shuffle is implemented.
function arena_enemy(ability_name)
    local ice_cream_arena = Tracker:FindObjectForCode("icecreamislandarenakey")
    local butter_arena = Tracker:FindObjectForCode("butterbuildingarenakey")
    local grape_arena = Tracker:FindObjectForCode("grapegardenarenakey")
    local yogurt_arena = Tracker:FindObjectForCode("yogurtyardarenakey")
    local orange_arena = Tracker:FindObjectForCode("orangeoceanarenakey")
    if level_access("l2") and ice_cream_arena.Active and stage_ability(ability_name, "s2_a") then
        return true
    elseif level_access("l3") and butter_arena.Active and stage_ability(ability_name, "s3_a") then
        return true
    elseif level_access("l4") and grape_arena.Active and stage_ability(ability_name, "s4_a") then
        return true
    elseif level_access("l5") and yogurt_arena.Active and stage_ability(ability_name, "s5_a") then
        return true
    elseif level_access("l6") and orange_arena.Active and stage_ability(ability_name, "s6_a") then
        return true
    end
    return false
end

-- Takes an ability and returns true if the player has access to a Museum level that contains said ability.
-- NOTE: Will need to be updated if stage shuffle is implemented.
function museum_enemy(ability_name)
    local vegetable_museum = Tracker:FindObjectForCode("vegetablevalleymuseumkey")
    local ice_cream_museum = Tracker:FindObjectForCode("icecreamislandmuseumkey")
    local butter_museum = Tracker:FindObjectForCode("butterbuildingmuseumkey")
    local grape_museum = Tracker:FindObjectForCode("grapegardenmuseumkey")
    local yogurt_museum = Tracker:FindObjectForCode("yogurtyardmuseumkey")
    local orange_museum = Tracker:FindObjectForCode("orangeoceanmuseumkey")
    if level_access("l1") and vegetable_museum.Active and stage_ability(ability_name, "s1_m") then
        return true
    elseif level_access("l2") and ice_cream_museum.Active and stage_ability(ability_name, "s2_m") then
        return true
    elseif level_access("l3") and butter_museum.Active and stage_ability(ability_name, "s3_m") then
        return true
    elseif level_access("l4") and grape_museum.Active and stage_ability(ability_name, "s4_m") then
        return true
    elseif level_access("l5") and yogurt_museum.Active and stage_ability(ability_name, "s5_m") then
        return true
    elseif level_access("l6") and orange_museum.Active and stage_ability(ability_name, "s6_m") then
        return true
    end
    return false
end
