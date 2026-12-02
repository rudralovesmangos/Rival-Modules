local v1 = game:GetService("ReplicatedStorage")
local v2 = game:GetService("Players")
local v_u_3 = require(v1.Modules.Utility)
local v_u_4 = require(v2.LocalPlayer.PlayerScripts.Modules.ViewModels.Grappler)
local v_u_5 = setmetatable({}, v_u_4)
v_u_5.__index = v_u_5
function v_u_5.new(...) -- name: new
	-- upvalues: (copy) v_u_4, (copy) v_u_5
	local v6 = v_u_4.new(...)
	local v7 = v_u_5
	local v8 = setmetatable(v6, v7)
	v8._shoot_particles_attachment = v8.ItemModel:WaitForChild("Body"):WaitForChild("Black"):WaitForChild("ShootParticles")
	v8:_Init()
	return v8
end
function v_u_5.PlayShootSounds(p9) -- name: PlayShootSounds
	-- upvalues: (copy) v_u_3
	p9:CreateSound("rbxassetid://139881930563519", 1.5, 1 + 0.1 * math.random(), true, 5)
	p9:CreateSound("rbxassetid://119208207944073", 0.875, 1 + 0.1 * math.random(), true, 5)
	v_u_3:PlayParticles(p9._shoot_particles_attachment)
end
function v_u_5.PlayPullSounds(p10) -- name: PlayPullSounds
	p10:CreateSound("rbxassetid://80351710007259", 1.5, 1 + 0.1 * math.random(), true, 5)
end
function v_u_5._Init(_) -- name: _Init end
return v_u_5