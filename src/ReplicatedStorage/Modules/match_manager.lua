local game_manager = require(script.Parent.game_manager)
local deck_manager = require(script.Parent.deck_manager)
local const_value = require(script.Parent.const_value)

local match_manager = {}

match_manager.MIN_BET_VALUE = 3

match_manager.player1_life = -1
match_manager.player2_life = -1

function match_manager.initialize()
    -- パラメータ初期化
    game_manager.bet_val = 1

    match_manager.player1_life = 10
    match_manager.player2_life = 10

    -- 山札作成
    deck_manager.decks = deck_manager.create_and_shuffle_deck()
    print("-- Initial Hand --")
    deck_manager.player1_hands, deck_manager.player2_hands = deck_manager.create_initial_hand(deck_manager.decks)
    -- print("Player 1's hand: " .. table.concat(deck_manager.player1_hands, ", "))
    -- print("Player 2's hand: " .. table.concat(deck_manager.player2_hands, ", "))
    match_manager.show_player_hands()
    match_manager.get_up_down() 
end

function match_manager.show_player_hands()
    local hand1 = deck_manager.get_suit_and_rank_index(deck_manager.player1_hands[1])
    local hand2 = deck_manager.get_suit_and_rank_index(deck_manager.player1_hands[2])

    print("Your Hand : ")
    print(hand1["suit_index"], hand2["suit_index"])
end


function match_manager.get_up_down() 
    print("player1")
    print(deck_manager.get_up_down(deck_manager.player1_hands))
    print("player2")
    print(deck_manager.get_up_down(deck_manager.player2_hands))
end

function match_manager.check_match_is_over()
    if match_manager.player1_life <= 0 then
        print("Player1 MATCH WIN")
        return const_value.PLAYER1_RET
    elseif match_manager.player2_life <= 0 then
        print("Player2 MATCH WIN")
        return const_value.PLAYER2_RET
    else
        print("Go to the next game")
        return 0
    end
end

-- 後処理
function match_manager.update_match_info(winner, bet_val)
    if winner == const_value.PLAYER1_RET then
        match_manager.player1_life = match_manager.player1_life + bet_val
        match_manager.player2_life = match_manager.player2_life - bet_val
    elseif winner == const_value.PLAYER2_RET then
        match_manager.player1_life = match_manager.player1_life - bet_val
        match_manager.player2_life = match_manager.player2_life + bet_val
    elseif winner == const_value.DRAW_RET then
        match_manager.player1_life = match_manager.player1_life + 0
        match_manager.player2_life = match_manager.player2_life - 0
    else
        print("ERROR")
        return
    end 
    print("Player1 Life : ".. match_manager.player1_life)
    print("Player2 Life : ".. match_manager.player2_life)
end

-- 前処理
function match_manager.start_next_game()
    deck_manager.set_card = {}
    deck_manager.fill_hands(deck_manager.decks)
    -- print("Player 1's hand: " .. table.concat(deck_manager.player1_hands, ", "))
    -- print("Player 2's hand: " .. table.concat(deck_manager.player2_hands, ", "))
    match_manager.show_player_hands()
    match_manager.get_up_down() 
    game_manager.current_round = game_manager.current_round + 1
end

return match_manager
