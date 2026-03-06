local match_manager = require("match_manager")
local game_manager = require("game_manager")



match_manager.initialize()

while match_manager.current_round <= match_manager.MAX_ROUND do
    print(" ")
    print("##### GAME " .. match_manager.current_round .. " START #####")
    winner = game_manager.game_demo()
    match_manager.update_match_info(winner)
    local check_match_is_over = match_manager.check_match_is_over()
    if check_match_is_over == const_value.PLAYER1_RET or check_match_is_over == const_value.PLAYER2_RET then 
        break
    end
    match_manager.start_next_game()
end