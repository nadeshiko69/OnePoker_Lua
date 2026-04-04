--!strict
-- キャラがワールドの踏み台を踏むとサーバーから通知され、ゲームモード用UIへ遷移する

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui") :: PlayerGui

local remotesFolder = ReplicatedStorage:WaitForChild("Remotes")
local openGameModeRemote = remotesFolder:WaitForChild("OpenGameMode") :: RemoteEvent

local function buildUi(): ScreenGui
	local existing = playerGui:FindFirstChild("GameFlowGui")
	if existing then
		existing:Destroy()
	end

	local gui = Instance.new("ScreenGui")
	gui.Name = "GameFlowGui"
	gui.ResetOnSpawn = false
	gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	gui.IgnoreGuiInset = false
	gui.Parent = playerGui

	-- 操作を邪魔しない薄いヒント（全画面を覆わない）
	local lobbyHint = Instance.new("Frame")
	lobbyHint.Name = "LobbyHint"
	lobbyHint.AnchorPoint = Vector2.new(0.5, 1)
	lobbyHint.Position = UDim2.new(0.5, 0, 1, -16)
	lobbyHint.Size = UDim2.new(0.55, 0, 0, 44)
	lobbyHint.BackgroundColor3 = Color3.fromRGB(18, 20, 26)
	lobbyHint.BackgroundTransparency = 0.35
	lobbyHint.BorderSizePixel = 0
	lobbyHint.Parent = gui

	local hintCorner = Instance.new("UICorner")
	hintCorner.CornerRadius = UDim.new(0, 10)
	hintCorner.Parent = lobbyHint

	local hintLabel = Instance.new("TextLabel")
	hintLabel.Size = UDim2.fromScale(1, 1)
	hintLabel.BackgroundTransparency = 1
	hintLabel.Font = Enum.Font.GothamMedium
	hintLabel.TextSize = 16
	hintLabel.TextColor3 = Color3.fromRGB(220, 224, 236)
	hintLabel.Text = "緑のスイッチに乗るとゲームが始まります"
	hintLabel.Parent = lobbyHint

	-- ゲームモード画面（最初は非表示）
	local gameRoot = Instance.new("Frame")
	gameRoot.Name = "GameModeRoot"
	gameRoot.Size = UDim2.fromScale(1, 1)
	gameRoot.BackgroundColor3 = Color3.fromRGB(18, 20, 26)
	gameRoot.BackgroundTransparency = 0.05
	gameRoot.BorderSizePixel = 0
	gameRoot.Visible = false
	gameRoot.Parent = gui

	local gameTitle = Instance.new("TextLabel")
	gameTitle.Name = "GameTitle"
	gameTitle.AnchorPoint = Vector2.new(0.5, 0.5)
	gameTitle.Position = UDim2.fromScale(0.5, 0.45)
	gameTitle.Size = UDim2.new(0.85, 0, 0, 40)
	gameTitle.BackgroundTransparency = 1
	gameTitle.Font = Enum.Font.GothamBold
	gameTitle.TextSize = 28
	gameTitle.TextColor3 = Color3.fromRGB(120, 220, 160)
	gameTitle.Text = "ゲームモード"
	gameTitle.Parent = gameRoot

	local gameHint = Instance.new("TextLabel")
	gameHint.Name = "GameHint"
	gameHint.AnchorPoint = Vector2.new(0.5, 0)
	gameHint.Position = UDim2.new(0.5, 0, 0.55, 0)
	gameHint.Size = UDim2.new(0.8, 0, 0, 60)
	gameHint.BackgroundTransparency = 1
	gameHint.Font = Enum.Font.Gotham
	gameHint.TextSize = 16
	gameHint.TextColor3 = Color3.fromRGB(150, 156, 176)
	gameHint.TextWrapped = true
	gameHint.Text = "ここに本番のポーカーUIやHUDを配置してください。"
	gameHint.Parent = gameRoot

	return gui
end

local gui = buildUi()
local lobbyHint = gui:WaitForChild("LobbyHint") :: Frame
local gameRoot = gui:WaitForChild("GameModeRoot") :: Frame

local transitioned = false

openGameModeRemote.OnClientEvent:Connect(function()
	if transitioned then
		return
	end
	transitioned = true

	lobbyHint.Visible = false
	gameRoot.Visible = true
end)
