-- card_config.lua
-- Cardの共通情報を定義
local card_config = {}

ranks = {
    [1] = "2",
    [2] = "3",
    [3] = "4",
    [4] = "5",
    [5] = "6",
    [6] = "7",
    [7] = "8",
    [8] = "9",
    [9] = "10",
    [10] = "J",
    [11] = "Q",
    [12] = "K",
    [13] = "A",
    [14] = "Joker"
}
local suits = { "Hearts", "Diamonds", "Clubs", "Spades", "Joker" }
JOKER_RANK  = 14
JOKER_SUIT = 5


function card_config.get_card_info(id)
    assert(type(id) == "number", "id must be a number")
    assert(id >= 1 and id <= 53, "id must be in range [1, 52]")

    if id == 53 then
        -- Joker
        local info = { id = 53, suit = JOKER_SUIT, rank = JOKER_RANK, label = "Joker" }
        return info
    end

    index = card_config.get_suit_and_rank_index(id)

    local suit = index["suit_index"]
    local rank = index["rank_index"]
    local label = string.format("%s %s", suit, rank)

    return { id = id, suit = suit, rank = rank, label = label }
end

function card_config.get_suit_and_rank_index(id)
    -- 1..13:Hearts, 14..26:Diamonds, 27..39:Clubs, 40..52:Spades
    if id == 53 then
        return {suit_index = JOKER_SUIT, rank_index = JOKER_RANK}
    end

    local suit_index = math.ceil(id / 13)                -- 1..4
    local rank_index = ((id - 1) % 13) + 1               -- 1..13

    return {suit_index = suit_index, rank_index = rank_index} 
end



return card_config