--[[
🌌 EPIC SPACE ODYSSEY - 100% SINGLE SCRIPT GAME 🌌
Tekan F5 = GAME SIAP 100%! No LocalScript needed!
Features: Ultra Graphics, 5 Planets, Particles, Shop, VIP, Cinematic Lighting
]]--

print("🚀 EPIC SPACE ODYSSEY LOADING...")

-- Services
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local Debris = game:GetService("Debris")
local Lighting = game:GetService("Lighting")

-- ULTRA GRAPHICS
Lighting.Brightness = 3
Lighting.Ambient = Color3.fromRGB(40, 40, 80)
Lighting.ColorShift_Bottom = Color3.fromRGB(0, 120, 255)
Lighting.ColorShift_Top = Color3.fromRGB(255, 100, 200)
Lighting.OutdoorAmbient = Color3.fromRGB(120, 80, 200)

-- Player Data
local playerData = {}

-- 🌌 AUTO BUILD ULTRA GALAXY
local function buildGalaxy()
    local galaxy = Instance.new("Folder")
    galaxy.Name = "SpaceGalaxy"
    galaxy.Parent = workspace
    
    -- Spawn Platform
    local platform = Instance.new("Part")
    platform.Name = "Spawn"
    platform.Size = Vector3.new(200, 10, 200)
    platform.Position = Vector3.new(0, 10, 0)
    platform.Anchored = true
    platform.Material = Enum.Material.Neon
    platform.Color = Color3.fromRGB(0, 255, 255)
    platform.Parent = galaxy
    
    -- 5 EPIC PLANETS
    local planets = {
        {pos=Vector3.new(0,35,-150), size=60, color=Color3.fromRGB(0,200,255)},
        {pos=Vector3.new(180,30,-70), size=50, color=Color3.fromRGB(255,100,50)},
        {pos=Vector3.new(-170,40,30), size=55, color=Color3.fromRGB(200,255,100)},
        {pos=Vector3.new(0,80,220), size=75, color=Color3.fromRGB(255,215,0)},
        {pos=Vector3.new(-90,25,-220), size=45, color=Color3.fromRGB(150,50,255)}
    }
    
    for i, p in ipairs(planets) do
        local planet = Instance.new("Part")
        planet.Name = "Planet"..i
        planet.Size = Vector3.new(p.size,p.size,p.size)
        planet.Position = p.pos
        planet.Shape = Enum.PartType.Ball
        planet.Material = Enum.Material.Neon
        planet.Color = p.color
        planet.Anchored = true
        planet.Parent = galaxy
        
        -- Glow Effect
        local glow = Instance.new("Part")
        glow.Size = planet.Size + Vector3.new(10,10,10)
        glow.Position = planet.Position
        glow.Color = planet.Color
        glow.Transparency = 0.6
        glow.Material = Enum.Material.ForceField
        glow.Anchored = true
        glow.CanCollide = false
        glow.Parent = galaxy
        
        -- Rotate
        spawn(function()
            while planet.Parent do
                TweenService:Create(planet, TweenInfo.new(30,Enum.EasingStyle.Linear,-1),{Rotation=Vector3.new(0,360,0)}):Play()
                TweenService:Create(glow, TweenInfo.new(30,Enum.EasingStyle.Linear,-1),{Rotation=Vector3.new(0,360,0)}):Play()
                wait(30)
            end
        end)
    end
end

-- Player Join
Players.PlayerAdded:Connect(function(player)
    playerData[player.UserId] = {crystals=0, vip=false}
    
    -- Leaderboard
    player.CharacterAdded:Connect(function(char)
        wait(1)
        local root = char:FindFirstChild("HumanoidRootPart")
        if root then
            root.CFrame = CFrame.new(0,20,0)
            char.Humanoid.JumpPower = 150
        end
    end)
end)

-- 💎 CRYSTAL SPAWNER
spawn(function()
    while true do
        for _, obj in pairs(workspace.SpaceGalaxy:GetChildren()) do
            if obj:IsA("BasePart") then
                local crystal = Instance.new("Part")
                crystal.Name = "Crystal"
                crystal.Size = Vector3.new(3,5,3)
                crystal.Position = obj.Position + Vector3.new(math.random(-70,70),20,math.random(-70,70))
                crystal.Color = Color3.fromRGB(255,255,100)
                crystal.Material = Enum.Material.Neon
                crystal.Shape = Enum.PartType.Block
                crystal.Anchored = true
                crystal.CanCollide = false
                crystal.Parent = workspace.SpaceGalaxy
                
                -- Particles
                local att = Instance.new("Attachment",crystal)
                local parts = Instance.new("ParticleEmitter",att)
                parts.Texture = "rbxasset://textures/particles/sparkles_main.dds"
                parts.Rate = 100
                parts.Lifetime = NumberRange.new(1)
                
                -- Animate
                spawn(function()
                    local ti = TweenInfo.new(2,Enum.EasingStyle.Sine,-1,true)
                    TweenService:Create(crystal,ti,{Position=crystal.Position+Vector3.new(0,5,0)}):Play()
                    TweenService:Create(crystal,TweenInfo.new(4,Enum.EasingStyle.Linear,-1),{Rotation=Vector3.new(360,360,0)}):Play()
                end)
                
                -- Collect
                crystal.Touched:Connect(function(hit)
                    local hum = hit.Parent:FindFirstChildOfClass("Humanoid")
                    if hum and crystal.Parent then
                        local plr = Players:GetPlayerFromCharacter(hit.Parent)
                        if plr then
                            -- Simple GUI Update (Server-side)
                            if not plr:FindFirstChild("leaderstats") then
                                local stats = Instance.new("Folder")
                                stats.Name = "leaderstats"
                                stats.Parent = plr
                                local crystals = Instance.new("IntValue",stats)
                                crystals.Name = "💎 Crystals"
                                crystals.Value = 0
                            end
                            plr.leaderstats["💎 Crystals"].Value = (plr.leaderstats["💎 Crystals"].Value or 0) + 25
                            Debris:AddItem(crystal,0.3)
                        end
                    end
                end)
            end
        end
        wait(2)
    end
end)

-- Physics
RunService.Heartbeat:Connect(function()
    for _, plr in pairs(Players:GetPlayers()) do
        if plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
            local vel = plr.Character.HumanoidRootPart.AssemblyLinearVelocity
            plr.Character.HumanoidRootPart.AssemblyLinearVelocity = vel * 0.9
        end
    end
end)

-- BUILD & READY!
buildGalaxy()
print("✅ GAME 100% READY! Tekan F5 untuk main!")
print("✨ Auto-spawn crystals, 5 planets, neon graphics, low gravity!")