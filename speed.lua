-- Speed Script by Walid
local WalkSpeedValue = 100 -- سرعة خيالية للسرقة

local function ApplySpeed(character)
    local humanoid = character:WaitForChild("Humanoid")
    humanoid.WalkSpeed = WalkSpeedValue
    
    -- كود يمنع اللعبة من تصفير سرعتك
    humanoid:GetPropertyChangedSignal("WalkSpeed"):Connect(function()
        if humanoid.WalkSpeed ~= WalkSpeedValue then
            humanoid.WalkSpeed = WalkSpeedValue
        end
    end)
end

local player = game.Players.LocalPlayer
if player.Character then ApplySpeed(player.Character) end
player.CharacterAdded:Connect(ApplySpeed)

print("Script Loaded! Speed is now: " .. WalkSpeedValue)
