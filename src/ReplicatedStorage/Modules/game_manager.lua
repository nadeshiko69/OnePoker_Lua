local deck_manager = require(script.Parent.deck_manager)
local const_value = require(script.Parent.const_value)
local game_manager = {}


game_manager.MAX_ROUND = 15
game_manager.PARENT_INTERVAL = 3

game_manager.bet_val = 0
game_manager.current_round = 0
game_manager.current_player = const_value.ERROR_RET
game_manager.drop_flag = false
game_manager.parent = const_value.ERROR_RET
game_manager.child  = const_value.ERROR_RET
game_manager.player1_ready = false
game_manager.player2_ready = false

function game_manager.initialize()
    game_manager.bet_val = 1
    game_manager.current_round  = game_manager.current_round + 1
    game_manager.detect_parent()
    game_manager.current_player = game_manager.parent
end

function game_manager.compare_set_cards(set_card)
    -- print(set_card["player1"])
    -- print(set_card["player2"])
    local player1_set_card_indexes = deck_manager.get_card_info(set_card["player1"])
    local player2_set_card_indexes = deck_manager.get_card_info(set_card["player2"])

    print("player1 setcard : ".. const_value.RANKS[player1_set_card_indexes["rank"]])
    print("player2_setcard : ".. const_value.RANKS[player2_set_card_indexes["rank"]])
    
    -- 先に特殊勝利条件を調査
    ---- JOKERによる特殊勝利
    if     player1_set_card_indexes["rank"] == const_value.JOKER_RANK then
        print("player1 win : joker")
        return const_value.PLAYER1_RET
    elseif player2_set_card_indexes["rank"] == const_value.JOKER_RANK then
        print("player2 win : joker")
        return const_value.PLAYER2_RET
    ---- 2による特殊勝利
    elseif const_value.RANKS[player1_set_card_indexes["rank"]] == "2" and const_value.RANKS[player2_set_card_indexes["rank"]] == "A" then
        print("player1 win : 2 beats A")
        return const_value.PLAYER1_RET
    elseif   const_value.RANKS[player1_set_card_indexes["rank"]] == "A" and const_value.RANKS[player2_set_card_indexes["rank"]] == "2" then
        print("player2 win : 2 beats A")
        return const_value.PLAYER2_RET
    end

    if     player1_set_card_indexes["rank"] > player2_set_card_indexes["rank"] then
        print("player1 win")
        return const_value.PLAYER1_RET
    elseif player1_set_card_indexes["rank"] < player2_set_card_indexes["rank"] then
        print("player2 win")
        return const_value.PLAYER2_RET
    elseif player1_set_card_indexes["rank"] == player2_set_card_indexes["rank"] then
        print("Draw")
        return const_value.DRAW_RET
    else
        print("ERROR.")
        return const_value.ERROR_RET
    end
end

function game_manager.detect_parent()
    tmp = (game_manager.current_round - 1) / game_manager.PARENT_INTERVAL
    if tmp % 2 == 0 then
        print("Parent : Player1")
        game_manager.parent = const_value.PLAYER1_RET
        game_manager.child  = const_value.PLAYER2_RET
    else
        print("Parent : Player2")
        game_manager.parent = const_value.PLAYER2_RET
        game_manager.child  = const_value.PLAYER1_RET
        end
end

function game_manager.raise_bet_val(tmp_bet_val)
    if bet_val > tmp_bet_val then
        print("BET VALUE FAILED")
        return const_value.ERROR_RET
    else
        bet_val = tmp_bet_val
        return const_value.OK_RET
    end
end

function game_manager.select_player_move()
    while true do
        print("Current Bet Value : " .. game_manager.bet_val)
        print("select c/r/d :")
        local input = io.read()
        if input ~= "c" and tonumber(input) == nil and input ~= "d" then
            print("please c/d or integer")
        elseif input == "c" then
            print("Call selected. current bet -> " .. game_manager.bet_val)
            game_manager.player1_ready = true
            break
        elseif tonumber(input) ~= nil then
            game_manager.bet_val = tonumber(input)
            print("Raise selected. current bet -> " .. game_manager.bet_val)
            game_manager.player1_ready = true
            game_manager.player2_ready = false
            break
        elseif input == "d" then
            print("Drop selected.")
            game_manager.drop_flag = true
        end
    end
end

function game_manager.wait_opponent_move()
    print("Opponent Move...")
    
    math.randomseed(os.time())
    local move = math.random(3)
    if move == 1 then       -- c
        print("Called.")
        game_manager.player2_ready = true
    elseif move == 2 then   -- r
        print("Raised.")
        game_manager.bet_val = game_manager.bet_val + 1
        game_manager.player2_ready = true
        game_manager.player1_ready = false
    elseif move == 3 then   -- d
        print("Dropped.")
        game_manager.drop_flag = true
    else
        print("Opponent Move Fail. : ".. move)
    end

    const_value.sleep(1)
end

return game_manager