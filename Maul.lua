local v1 = game:GetService("ReplicatedStorage")
local v2 = game:GetService("Players")
local v_u_3 = require(v1.Modules.BetterDebris)
local v_u_4 = require(v1.Modules.Utility)
local v_u_5 = require(v2.LocalPlayer.PlayerScripts.Modules:WaitForChild("ClientReplicatedClasses"):WaitForChild("ClientFighter"):WaitForChild("ClientItem"):WaitForChild("ClientViewModel"))
local v_u_6 = v2.LocalPlayer.PlayerScripts.Assets.Misc.MaulSlamParticles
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
function v_u_7.SlamSoundEffect(_, p11, _) -- name: SlamSoundEffect
	-- upvalues: (copy) v_u_4
	v_u_4:CreateSound("rbxassetid://72483809453170", 1 + 0.25 * math.random(), 0.9 + 0.2 * math.random(), p11, true, 10)
	v_u_4:CreateSound("rbxassetid://129922197154277", 1 + 0.25 * math.random(), 0.9 + 0.2 * math.random(), p11, true, 10)
end
function v_u_7.SlamEffect(_, p12, p13) -- name: SlamEffect
	-- upvalues: (copy) v_u_6, (copy) v_u_3, (copy) v_u_4
	local v14 = v_u_6:Clone()
	v14.CFrame = CFrame.new(p12) + Vector3.new(0, 0.1, 0)
	v14.Parent = workspace
	v_u_3:AddItem(v14, 10)
	v_u_4:ScaleParticleEmitter(v14, p13 / 32)
	v_u_4:PlayParticles(v14)
end
function v_u_7._Init(_) -- name: _Init end
return v_u_7