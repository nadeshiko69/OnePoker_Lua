local deck_manager = require(script.Parent.deck_manager)
local const_value = require(script.Parent.const_value)
local game_manager = {}

-- 1 Game Demo
function game_manager.game_demo()
    print("-- set card --")
    deck_manager.set_card_from_hand(deck_manager.player1_hands, 1, "player1")
    deck_manager.pop_card_from_hand(deck_manager.player1_hands, 1)
    deck_manager.set_card_from_hand(deck_manager.player2_hands, 2, "player2")
    deck_manager.pop_card_from_hand(deck_manager.player2_hands, 2)

    print("SET : " .. deck_manager.set_card["player1"] .. " vs " .. deck_manager.set_card["player2"])
    -- print("Player 1's hand: " .. table.concat(deck_manager.player1_hands, ", "))
    -- print("Player 2's hand: " .. table.concat(deck_manager.player2_hands, ", "))

    return game_manager.compare_set_cards(deck_manager.set_card)
end

function game_manager.compare_set_cards(set_card)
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

return game_manager