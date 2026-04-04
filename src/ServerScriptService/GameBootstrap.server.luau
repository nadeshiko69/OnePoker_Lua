--!strict
-- ワールド上の踏み台をキャラが踏んだら、そのプレイヤーにゲームモードUI表示を指示する
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")

local remotesFolder = ReplicatedStorage:FindFirstChild("Remotes")
if not remotesFolder then
	remotesFolder = Instance.new("Folder")
	remotesFolder.Name = "Remotes"
	remotesFolder.Parent = ReplicatedStorage
end

local openGameMode = remotesFolder:FindFirstChild("OpenGameMode") :: RemoteEvent?
if not openGameMode then
	openGameMode = Instance.new("RemoteEvent")
	openGameMode.Name = "OpenGameMode"
	openGameMode.Parent = remotesFolder
end

-- 旧版クライアント用（存在しても無害）
local legacyEnter = remotesFolder:FindFirstChild("EnterGameMode")
if legacyEnter then
	legacyEnter:Destroy()
end

local function getPlayerFromTouchedPart(otherPart: BasePart): Player?
	local model = otherPart:FindFirstAncestorOfClass("Model")
	if not model then
		return nil
	end
	if not model:FindFirstChildOfClass("Humanoid") then
		return nil
	end
	return Players:GetPlayerFromCharacter(model)
end

local areaFolder = Workspace:FindFirstChild("StartSwitchArea")
if not areaFolder then
	areaFolder = Instance.new("Folder")
	areaFolder.Name = "StartSwitchArea"
	areaFolder.Parent = Workspace
end

local footSwitch = areaFolder:FindFirstChild("FootSwitch") :: Part?
if not footSwitch then
	footSwitch = Instance.new("Part")
	footSwitch.Name = "FootSwitch"
	footSwitch.Anchored = true
	footSwitch.CanCollide = true
	footSwitch.Size = Vector3.new(10, 1, 8)
	-- デフォルトベースプレート想定（上面付近）。Studio で位置調整してください。
	footSwitch.Position = Vector3.new(0, 1, 18)
	footSwitch.Material = Enum.Material.Neon
	footSwitch.Color = Color3.fromRGB(55, 190, 115)
	footSwitch.Parent = areaFolder
end

if not footSwitch:FindFirstChild("PromptBillboard") then
	local bb = Instance.new("BillboardGui")
	bb.Name = "PromptBillboard"
	bb.Size = UDim2.fromOffset(280, 56)
	bb.StudsOffset = Vector3.new(0, 4, 0)
	bb.AlwaysOnTop = true
	bb.Parent = footSwitch

	local label = Instance.new("TextLabel")
	label.Size = UDim2.fromScale(1, 1)
	label.BackgroundColor3 = Color3.fromRGB(20, 22, 28)
	label.BackgroundTransparency = 0.25
	label.BorderSizePixel = 0
	label.Font = Enum.Font.GothamBold
	label.TextSize = 20
	label.TextColor3 = Color3.fromRGB(240, 245, 255)
	label.Text = "ここを踏んでゲーム開始"
	label.Parent = bb

	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 8)
	corner.Parent = label
end

footSwitch.Touched:Connect(function(otherPart: BasePart)
	local player = getPlayerFromTouchedPart(otherPart)
	if not player then
		return
	end
	if player:GetAttribute("InGameMode") == true then
		return
	end

	player:SetAttribute("InGameMode", true)
	openGameMode:FireClient(player)
end)
