
local const_value = require(script.Parent.const_value)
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

function deck_manager.get_card_info(id)
    assert(type(id) == "number", "id must be a number")
    assert(id >= 1 and id <= 53, "id must be in range [1, 52]")

    if id == 53 then
        -- Joker
        local info = { id = 53, suit = const_value.JOKER_SUIT, rank = const_value.JOKER_RANK, label = "Joker" }
        return info
    end

    index = deck_manager.get_suit_and_rank_index(id)

    local suit = index["suit_index"]
    local rank = index["rank_index"]
    local label = string.format("%s %s", suit, rank)

    return { id = id, suit = suit, rank = rank, label = label }
end

function deck_manager.get_suit_and_rank_index(id)
    -- 1..13:Hearts, 14..26:Diamonds, 27..39:Clubs, 40..52:Spades
    if id == 53 then
        return {suit_index = const_value.JOKER_SUIT, rank_index = const_value.JOKER_RANK}
    end

    local suit_index = math.ceil(id / 13)                -- 1..4
    local rank_index = ((id - 1) % 13) + 1               -- 1..13

    return {suit_index = suit_index, rank_index = rank_index} 
end

function deck_manager.get_up_down(hand)
    local up_cards = 0
    if deck_manager.get_suit_and_rank_index(hand[1])["rank_index"] > 7 then
        up_cards = up_cards + 1
    end
    if deck_manager.get_suit_and_rank_index(hand[1])["rank_index"] > 7 then
        up_cards = up_cards + 1
    end

    if up_cards == 0 then
        print("DOWN / DOWN")
    elseif up_cards == 1 then
        print("UP / DOWN")
    elseif up_cards == 2 then
        print("UP / UP")
    else
        print("up down failed.")
    end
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