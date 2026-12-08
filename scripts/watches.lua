Archipelago:AddClearHandler("clear handler", OnClear)
Archipelago:AddItemHandler("item handler", OnItem)
Archipelago:AddLocationHandler("location handler", OnLocation)

Archipelago:AddSetReplyHandler("notify handler", OnNotify)
Archipelago:AddRetrievedHandler("notify launch handler", OnNotifyLaunch)
ScriptHost:AddWatchForCode("settings autofill handler", "autofill_settings", AutoFill)

ScriptHost:AddWatchForCode("ability resetter", "reset_abilities", ability_reset)
ScriptHost:AddWatchForCode("ability clearer", "clear_abilities", ability_clear)
ScriptHost:AddWatchForCode("ability filler", "fill_abilities", ability_fill)

ScriptHost:AddWatchForCode("unlocked ability filler", "fill_unlocked_abilities", unlock_ability_fill)
