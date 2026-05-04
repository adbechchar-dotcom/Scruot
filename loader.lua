-- [[ BIKE OF HELL: INTERNAL DEV TOOL ]] --
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

local lp = Players.LocalPlayer
local char = lp.Character or lp.CharacterAdded:Wait()

-- State Variables
_G.Noclip = false
_G.Fly = false
local speed = 100

-- THE NOCLIP LOGIC (Method C)
-- We use Stepped because it runs right before physics are calculated
RunService.Stepped:Connect(function()
    if _G.Noclip then
        for _, part in pairs(char:GetDescendants()) do
            if part:IsA("BasePart") and part.CanCollide == true then
                part.CanCollide = false
            end
        end
    end
end)

-- THE FLY LOGIC
local bv = Instance.new("BodyVelocity")
bv.MaxForce = Vector3.new(0, 0, 0)
bv.Velocity = Vector3.new(0, 0, 0)

-- Connect to a random part of the character (RootPart is best)
local root = char:WaitForChild("HumanoidRootPart")
bv.Parent = root

RunService.RenderStepped:Connect(function()
    if _G.Fly then
        bv.MaxForce = Vector3.new(9e9, 9e9, 9e9)
        local cam = workspace.CurrentCamera
        bv.Velocity = cam.CFrame.LookVector * speed
    else
        bv.MaxForce = Vector3.new(0, 0, 0)
    end
end)

-- KEYBINDS
UserInputService.InputBegan:Connect(function(input, gpe)
    if gpe then return end
    if input.KeyCode == Enum.KeyCode.N then
        _G.Noclip = not _G.Noclip
        print("Noclip State: " .. tostring(_G.Noclip))
    elseif input.KeyCode == Enum.KeyCode.E then
        _G.Fly = not _G.Fly
        print("Fly State: " .. tostring(_G.Fly))
    end
end)

print("Dev Tool Loaded: Press 'N' for Noclip, 'E' for Fly")
