print("Game Start: server script boot")

local ok, match_manager_or_err = pcall(require, game.ReplicatedStorage.Modules.match_manager)
if not ok then
    warn("Failed to require match_manager: " .. tostring(match_manager_or_err))
    return
end

match_manager_or_err.initialize()
print("Game Start: initialize done")
