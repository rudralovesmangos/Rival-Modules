local v1 = game:GetService("ReplicatedStorage")
local v2 = game:GetService("Players")
local v_u_3 = require(v1.Modules.BetterDebris)
local v_u_4 = require(v1.Modules.Utility)
local v_u_5 = require(v2.LocalPlayer.PlayerScripts.Modules.ViewModels["Grenade Launcher"])
local v_u_6 = v2.LocalPlayer.PlayerScripts.Assets.Misc:WaitForChild("MineraliteExplosionEffect")
local v_u_7 = { Color3.fromRGB(139, 45, 216), Color3.fromRGB(216, 162, 35) }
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
	-- upvalues: (copy) v_u_3, (copy) v_u_4, (copy) v_u_6
	local v14 = Instance.new("Part")
	v14.CanCollide = false
	v14.CanQuery = false
	v14.Anchored = true
	v14.Transparency = 1
	v14.CFrame = CFrame.new(p12)
	v14.Parent = workspace
	v_u_3:AddItem(v14, 5)
	v_u_4:CreateSound("rbxassetid://13455969017", 0.25, 0.75 + 0.15 * math.random(), v14, true, 10)
	v_u_4:CreateSound("rbxassetid://100990596459361", 0.75, 0.9 + 0.2 * math.random(), v14, true, 10)
	for _, v15 in pairs(v_u_6:GetChildren()) do
		v15:Clone().Parent = v14
	end
	for _, v16 in pairs(v14:GetDescendants()) do
		if not v16:IsA("ParticleEmitter") then
			continue
		end
		v_u_4:ScaleParticleEmitter(v16, p13 / 12)
	end
	v_u_4:PlayParticles(v14)
end
function v_u_8._Init(p_u_17) -- name: _Init
	-- upvalues: (copy) v_u_7
	task.defer(function()
		-- upvalues: (copy) p_u_17, (ref) v_u_7
		p_u_17.ClientItem.ProjectileShot:Connect(function(_, p18)
			-- upvalues: (ref) v_u_7
			p18.MeshPart.Color = v_u_7[math.random(#v_u_7)]
		end)
	end)
end
return v_u_8