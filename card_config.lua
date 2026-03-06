-- card_config.lua
-- Cardの共通情報を定義
local card_config = {}



function card_config.get_suit_and_rank_index(id)
    -- 1..13:Hearts, 14..26:Diamonds, 27..39:Clubs, 40..52:Spades
    if id == 53 then
        return {suit_index = const_value.JOKER_SUIT, rank_index = const_value.JOKER_RANK}
    end

    local suit_index = math.ceil(id / 13)                -- 1..4
    local rank_index = ((id - 1) % 13) + 1               -- 1..13

    return {suit_index = suit_index, rank_index = rank_index} 
end



return card_config