local v1 = game:GetService("Players")
local v_u_2 = require(v1.LocalPlayer.PlayerScripts.Modules.ViewModels.Flamethrower)
local v_u_3 = setmetatable({}, v_u_2)
v_u_3.__index = v_u_3
function v_u_3.new(...) -- name: new
	-- upvalues: (copy) v_u_2, (copy) v_u_3
	local v4 = v_u_2.new(...)
	local v5 = v_u_3
	local v6 = setmetatable(v4, v5)
	v6:_Init()
	return v6
end
function v_u_3.PlayAirblastSoundEffect(p7) -- name: PlayAirblastSoundEffect
	p7:CreateSound("rbxassetid://17209245422", 1, 1, true, 5)
	p7:CreateSound("rbxassetid://113753648748200", 1.125, 1 + 0.1 * math.random(), true, 10)
end
function v_u_3._CreateFlameSoundEffects(p8) -- name: _CreateFlameSoundEffects
	return { p8:CreateSound("rbxassetid://100941596743597", 1.5, 1, true) }
end
function v_u_3._Init(_) -- name: _Init end
return v_u_3