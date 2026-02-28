local frame = CreateFrame("Frame")

local COMBAT_THRESHOLD = 1024000
-- 8MB Default for out-of-combat (Blizzard's typical default)
local NORMAL_THRESHOLD = 8192

frame:SetScript("OnEvent", function()
    if (event == "PLAYER_REGEN_DISABLED") then
        -- Entering Combat: Crank the limit so GC doesn't run
        collectgarbage(COMBAT_THRESHOLD)
        -- DEFAULT_CHAT_FRAME:AddMessage("CombatGC: GC Paused for combat.")

    elseif (event == "PLAYER_REGEN_ENABLED") then
        -- Leaving Combat: Lower the limit and force a cleanup
        collectgarbage(NORMAL_THRESHOLD)
        -- Calling it with 0 forces an immediate collection in 1.12
        collectgarbage(0)
        -- DEFAULT_CHAT_FRAME:AddMessage("CombatGC: Combat over, memory purged.")
    end
end)

frame:RegisterEvent("PLAYER_REGEN_DISABLED")
frame:RegisterEvent("PLAYER_REGEN_ENABLED")
