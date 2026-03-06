
local card_conf = require("card_config")
local deck_manager = {}

deck_manager.set_card = {}
deck_manager.player1_hands = {}
deck_manager.player2_hands = {}
deck_manager.decks = {}

function deck_manager.create_and_shuffle_deck()
    local min = 1
    local max = 53
    local numbers = {}
    for i = min, max do
        table.insert(numbers, i)
    end

    -- Fisher–Yates シャッフル
    math.randomseed(os.time())
    for i = #numbers, 2, -1 do
        local j = math.random(1, i)
        numbers[i], numbers[j] = numbers[j], numbers[i]
    end
    return numbers
end

function deck_manager.create_initial_hand(deck)
    local hand_player1 = {}
    local hand_player2 = {}

    -- Player 1
    table.insert(hand_player1, table.remove(deck))
    table.insert(hand_player1, table.remove(deck))

    -- Player 2
    table.insert(hand_player2, table.remove(deck))
    table.insert(hand_player2, table.remove(deck))

    return hand_player1, hand_player2
end

function deck_manager.pop_card_from_hand(hand, index)
    assert(index == 1 or index == 2, "index must be 1 or 2")
    return table.remove(hand, index)
end

function deck_manager.set_card_from_hand(hand, index, player)
    deck_manager.set_card[player] = hand[index]
end

function deck_manager.fill_hands(deck)
    table.insert(deck_manager.player1_hands, table.remove(deck))
    table.insert(deck_manager.player2_hands, table.remove(deck)) 
end


-- -- Demo
-- local decks = create_and_shuffle_deck()
-- print(table.concat(decks, ", "))


-- print("-- Initial Hand --")
-- local player1_hands, player2_hands = create_initial_hand(decks)
-- print("Player 1's hand: " .. table.concat(player1_hands, ", "))
-- print("Player 2's hand: " .. table.concat(player2_hands, ", "))

-- print("----")
-- print("-- set card --")
-- print("----")
-- set_card_from_hand(player1_hands, 1, "player1")
-- pop_card_from_hand(player1_hands, 1)
-- set_card_from_hand(player2_hands, 2, "player2")
-- pop_card_from_hand(player2_hands, 2)
-- print("SET : " .. set_card["player1"] .. " vs " .. set_card["player2"])
-- print("Player 1's hand: " .. table.concat(player1_hands, ", "))
-- print("Player 2's hand: " .. table.concat(player2_hands, ", "))


-- print("----")
-- print("-- open card --")
-- print("----")
-- compare_set_cards(set_card)


return deck_manager