local v1 = game:GetService("Players")
local v_u_2 = require(v1.LocalPlayer.PlayerScripts.Modules.ViewModels.Grappler)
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
function v_u_3.PlayShootSounds(p7) -- name: PlayShootSounds
	p7:CreateSound("rbxassetid://100300369951636", 1.25, 1 + 0.1 * math.random(), true, 10)
	p7:CreateSound("rbxassetid://131248992892383", 1.25, 1 + 0.1 * math.random(), true, 10)
end
function v_u_3.PlayPullSounds(p8) -- name: PlayPullSounds
	p8:CreateSound("rbxassetid://97538682393106", 1.25, 1 + 0.1 * math.random(), true, 10)
end
function v_u_3._Init(_) -- name: _Init end
return v_u_3