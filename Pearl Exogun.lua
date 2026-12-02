local v1 = game:GetService("ReplicatedStorage")
local v2 = game:GetService("Players")
local v_u_3 = require(v1.Modules.Utility)
local v_u_4 = require(v2.LocalPlayer.PlayerScripts.Modules.ViewModels.Exogun)
local v_u_5 = v2.LocalPlayer.PlayerScripts.Assets.Misc:WaitForChild("PearlExogunExplosionParticles")
local v_u_6 = ColorSequence.new(Color3.fromRGB(255, 215, 246))
local v_u_7 = setmetatable({}, v_u_4)
v_u_7.__index = v_u_7
function v_u_7.new(...) -- name: new
	-- upvalues: (copy) v_u_4, (copy) v_u_7
	local v8 = v_u_4.new(...)
	local v9 = v_u_7
	local v10 = setmetatable(v8, v9)
	v10:_Init()
	return v10
end
function v_u_7.GetFriendlyTracerColor(_) -- name: GetFriendlyTracerColor
	-- upvalues: (copy) v_u_6
	return v_u_6
end
function v_u_7.ExplosionEffect(p11, p12, p13) -- name: ExplosionEffect
	-- upvalues: (copy) v_u_4, (copy) v_u_5, (copy) v_u_3
	v_u_4.ExplosionEffect(p11, p12, p13, v_u_5)
	v_u_3:CreateSound("rbxassetid://121938614359106", 1, 1 + 0.25 * math.random(), p12, true, 10)
end
function v_u_7._Init(_) -- name: _Init end
return v_u_7