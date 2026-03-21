print("Game Start")

local Modules = game.ReplicatedStorage.Modules

-- require失敗したらエラー停止させる
local ok_m, match_manager = pcall(require, Modules.match_manager)
if not ok_m then
	warn("Failed to require match_manager: " .. tostring(match_manager))
	return
end

local ok_g, game_manager = pcall(require, Modules.game_manager)
if not ok_g then
	warn("Failed to require game_manager: " .. tostring(game_manager))
	return
end

local ok_c, const_value = pcall(require, Modules.const_value)
if not ok_c then
	warn("Failed to require const_value: " .. tostring(const_value))
	return
end


match_manager.initialize()

while match_manager.current_round <= match_manager.MAX_ROUND do
	print("")
	print("##### GAME " .. match_manager.current_round .. " START #####")
	local winner = game_manager.game_demo()
	match_manager.update_match_info(winner, match_manager.MIN_BET_VALUE)
	print(
		string.format(
			"[Round %d] winner=%d bet=%d | P1 life=%d P2 life=%d",
			match_manager.current_round,
			winner,
			match_manager.MIN_BET_VALUE,
			match_manager.player1_life,
			match_manager.player2_life
		)
	)
	local match_status = match_manager.check_match_is_over()
	if match_status == const_value.PLAYER1_RET or match_status == const_value.PLAYER2_RET then
		break
	end
	match_manager.start_next_game()
end

print("Match loop finished at round " .. tostring(match_manager.current_round))
