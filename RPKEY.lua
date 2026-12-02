local v1 = game:GetService("ReplicatedStorage")
local v2 = game:GetService("Players")
local v_u_3 = require(v1.Modules.BetterDebris)
local v_u_4 = require(v1.Modules.Utility)
local v_u_5 = require(v2.LocalPlayer.PlayerScripts.Controllers.WrapController)
local v_u_6 = require(v2.LocalPlayer.PlayerScripts.Modules.ViewModels.BaseRPG)
local v_u_7 = v2.LocalPlayer.PlayerScripts.Assets.Misc:WaitForChild("RPKEYExplosionEffect"):WaitForChild("Attachment")
local v_u_8 = setmetatable({}, v_u_6)
v_u_8.__index = v_u_8
function v_u_8.new(...) -- name: new
	-- upvalues: (copy) v_u_6, (copy) v_u_8
	local v9 = v_u_6.new(...)
	local v10 = v_u_8
	local v11 = setmetatable(v9, v10)
	v11:_Init()
	return v11
end
function v_u_8.PlayAimSound(p12, p13) -- name: PlayAimSound
	p12:CreateSound("rbxassetid://96253147006478", 0.375, 2 + (p13 and 0.1 or 0), true, 5)
end
function v_u_8.ExplosionEffect(p14, p15, p16) -- name: ExplosionEffect
	-- upvalues: (copy) v_u_3, (copy) v_u_4, (copy) v_u_7, (copy) v_u_5
	local v17 = Instance.new("Part")
	v17.CanCollide = false
	v17.CanQuery = false
	v17.Anchored = true
	v17.Transparency = 1
	v17.CFrame = CFrame.new(p15)
	v17.Parent = workspace
	v_u_3:AddItem(v17, 5)
	v_u_4:CreateSound("rbxassetid://13455969017", 0.5, 0.9 + 0.2 * math.random(), v17, true, 10)
	v_u_4:CreateSound("rbxassetid://18179281854", 2, 0.9 + 0.2 * math.random(), v17, true, 10)
	local v18 = v_u_7:Clone()
	for _, v19 in pairs(v18:GetChildren()) do
		if not v19:IsA("ParticleEmitter") then
			continue
		end
		v_u_4:ScaleParticleEmitter(v19, p16 / 20)
	end
	v18.PointLight.Range = p16 * 2
	v18.Parent = v17
	v_u_5:ApplyWrap(v_u_5:RecordOriginalWrapProperties(v18), p14.ClientItem:GetWrap(), true)
	v_u_4:PlayParticles(v18)
end
function v_u_8._Init(p20) -- name: _Init
	p20:_RegisterAmmoVisual(p20.ItemModel:WaitForChild("Rocket"):WaitForChild("Head"))
end
return v_u_8