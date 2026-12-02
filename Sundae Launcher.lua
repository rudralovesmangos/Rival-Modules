local v1 = game:GetService("ReplicatedStorage")
local v2 = game:GetService("Players")
local v_u_3 = require(v1.Modules.BetterDebris)
local v_u_4 = require(v1.Modules.Utility)
local v_u_5 = require(v2.LocalPlayer.PlayerScripts.Modules.ViewModels.BaseRPG)
local v_u_6 = v2.LocalPlayer.PlayerScripts.Assets.Misc:WaitForChild("SundaeExplosionEffect"):WaitForChild("Attachment")
local v_u_7 = setmetatable({}, v_u_5)
v_u_7.__index = v_u_7
function v_u_7.new(...) -- name: new
	-- upvalues: (copy) v_u_5, (copy) v_u_7
	local v8 = v_u_5.new(...)
	local v9 = v_u_7
	local v10 = setmetatable(v8, v9)
	v10:_Init()
	return v10
end
function v_u_7.ExplosionEffect(_, p11, p12) -- name: ExplosionEffect
	-- upvalues: (copy) v_u_3, (copy) v_u_4, (copy) v_u_6
	local v13 = Instance.new("Part")
	v13.CanCollide = false
	v13.CanQuery = false
	v13.Anchored = true
	v13.Transparency = 1
	v13.CFrame = CFrame.new(p11)
	v13.Parent = workspace
	v_u_3:AddItem(v13, 5)
	v_u_4:CreateSound("rbxassetid://13455969017", 0.375, 0.75 + 0.15 * math.random(), v13, true, 10)
	v_u_4:CreateSound("rbxassetid://123346592580793", 1.25, 0.9 + 0.2 * math.random(), v13, true, 10)
	local v14 = v_u_6:Clone()
	for _, v15 in pairs(v14:GetChildren()) do
		if not v15:IsA("ParticleEmitter") then
			continue
		end
		v_u_4:ScaleParticleEmitter(v15, p12 / 12)
	end
	v14.PointLight.Range = p12 * 2
	v14.Parent = v13
	v_u_4:PlayParticles(v14)
end
function v_u_7._Init(p16) -- name: _Init
	p16:_RegisterAmmoVisual(p16.ItemModel:WaitForChild("Rocket"):WaitForChild("MeshPart1"))
	p16:_RegisterAmmoVisual(p16.ItemModel:WaitForChild("Rocket"):WaitForChild("MeshPart2"))
	p16:_RegisterAmmoVisual(p16.ItemModel:WaitForChild("Rocket"):WaitForChild("MeshPart3"))
	p16:_RegisterAmmoVisual(p16.ItemModel:WaitForChild("Rocket"):WaitForChild("MeshPart4"))
	p16:_RegisterAmmoVisual(p16.ItemModel:WaitForChild("Rocket"):WaitForChild("MeshPart5"))
	p16:_RegisterAmmoVisual(p16.ItemModel:WaitForChild("Rocket"):WaitForChild("MeshPart6"))
	p16:_RegisterAmmoVisual(p16.ItemModel:WaitForChild("Rocket"):WaitForChild("MeshPart7"))
	p16:_RegisterAmmoVisual(p16.ItemModel:WaitForChild("Rocket"):WaitForChild("MeshPart8"))
end
return v_u_7