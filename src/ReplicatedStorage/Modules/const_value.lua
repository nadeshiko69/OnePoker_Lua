local const_value = {}

-- 勝敗を表す返り値
const_value.PLAYER1_RET = 1
const_value.PLAYER2_RET = 2
const_value.DRAW_RET = 0
const_value.ERROR_RET = -1
const_value.OK_RET = 98    
const_value.NG_RET = 99


-- カードの数値とスーツ
const_value.RANKS = {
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
const_value.SUITS = { "Hearts", "Diamonds", "Clubs", "Spades", "Joker" }
const_value.JOKER_RANK  = 14
const_value.JOKER_SUIT = 5

function const_value.sleep(n)
    os.execute("sleep " .. tonumber(n)) -- Linux
end
-- function sleep(n)
-- if n > 0 then
-- os.execute("ping -n " .. tonumber(n + 1) .. " localhost > NUL")
-- end
-- end

-- -- Playerインスタンス作成
-- local player = require("player_manager")
-- player1 = Player:new("Player")
-- player2 = Player:new("CPU")

return const_value