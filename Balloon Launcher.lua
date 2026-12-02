local v1 = game:GetService("ReplicatedStorage")
local v2 = game:GetService("Players")
local v_u_3 = require(v1.Modules.BetterDebris)
local v_u_4 = require(v1.Modules.Utility)
local v_u_5 = require(v2.LocalPlayer.PlayerScripts.Modules.ViewModels["Grenade Launcher"])
local v_u_6 = v2.LocalPlayer.PlayerScripts.Assets.Misc:WaitForChild("BalloonExplosionEffect"):WaitForChild("Attachment")
local v_u_7 = { ColorSequence.new(Color3.fromRGB(61, 90, 255)), ColorSequence.new(Color3.fromRGB(88, 255, 62)), ColorSequence.new(Color3.fromRGB(255, 232, 57)) }
local v_u_8 = setmetatable({}, v_u_5)
v_u_8.__index = v_u_8
function v_u_8.new(...) -- name: new
	-- upvalues: (copy) v_u_5, (copy) v_u_8
	local v9 = v_u_5.new(...)
	local v10 = v_u_8
	local v11 = setmetatable(v9, v10)
	v11:_Init()
	return v11
end
function v_u_8.ExplosionEffect(_, p12, p13) -- name: ExplosionEffect
	-- upvalues: (copy) v_u_3, (copy) v_u_4, (copy) v_u_7, (copy) v_u_6
	local v14 = Instance.new("Part")
	v14.CanCollide = false
	v14.CanQuery = false
	v14.Anchored = true
	v14.Transparency = 1
	v14.CFrame = CFrame.new(p12)
	v14.Parent = workspace
	v_u_3:AddItem(v14, 5)
	v_u_4:CreateSound("rbxassetid://13455969017", 0.375, 0.75 + 0.15 * math.random(), v14, true, 10)
	v_u_4:CreateSound("rbxassetid://101824947434055", 1.25, 0.9 + 0.2 * math.random(), v14, true, 10)
	local v15 = v_u_7[math.random(#v_u_7)]
	local v16 = v_u_6:Clone()
	v16.flash.Color = v15
	v16.impact1.Color = v15
	v16.impact2.Color = v15
	v16.specs2Balloon.Color = v15
	v16.specs2Balloon2.Color = v15
	v16.Parent = v14
	for _, v17 in pairs(v16:GetChildren()) do
		if not v17:IsA("ParticleEmitter") then
			continue
		end
		v_u_4:ScaleParticleEmitter(v17, p13 / 12)
	end
	v_u_4:PlayParticles(v16)
end
function v_u_8._Init(_) -- name: _Init end
return v_u_8