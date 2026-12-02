local v1 = game:GetService("Players")
local v_u_2 = require(v1.LocalPlayer.PlayerScripts.Modules.ViewModels.Minigun)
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
function v_u_3._CreateMinigunShootingSounds(p7) -- name: _CreateMinigunShootingSounds
	local v8 = p7:CreateSound("rbxassetid://17246880027", 8.75, 0.75, true)
	v8.TimePosition = 0.25 + 0.25 * math.random()
	v8.Looped = true
	return { v8 }
end
function v_u_3._CreateMinigunWindingSounds(p9) -- name: _CreateMinigunWindingSounds
	local v10 = p9:CreateSound("rbxassetid://17251084003", 0.5, 0.75, true)
	v10.TimePosition = 2
	v10.Looped = true
	return { v10 }
end
function v_u_3._Init(_) -- name: _Init end
return v_u_3