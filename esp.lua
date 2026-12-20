
local Players = game:GetService("Players")

local ESP_ENABLED = true

local function createESP(player)
    if player == Players.LocalPlayer then
        return
    end

    local function setupCharacter(character)
        if not ESP_ENABLED then return end

        local old = character:FindFirstChild("PlayerESP")
        if old then old:Destroy() end

        local highlight = Instance.new("Highlight")
        highlight.Name = "PlayerESP"
        highlight.Adornee = character
        highlight.FillColor = Color3.fromRGB(255, 60, 60)
        highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
        highlight.FillTransparency = 0.5
        highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
        highlight.Parent = character
    end

    if player.Character then
        setupCharacter(player.Character)
    end

    player.CharacterAdded:Connect(setupCharacter)
end

for _, player in ipairs(Players:GetPlayers()) do
    createESP(player)
end

Players.PlayerAdded:Connect(createESP)