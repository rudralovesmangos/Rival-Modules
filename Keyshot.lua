local v1 = game:GetService("Players")
local v_u_2 = require(v1.LocalPlayer.PlayerScripts.Modules.ViewModels.BaseSlingshot)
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
function v_u_3.PlayAimSound(p7, p8) -- name: PlayAimSound
	p7:CreateSound("rbxassetid://96253147006478", 0.375, 2 + (p8 and 0.1 or 0), true, 5)
end
function v_u_3._Init(p9) -- name: _Init
	p9:_RegisterDefaultAmmoVisuals()
end
return v_u_3