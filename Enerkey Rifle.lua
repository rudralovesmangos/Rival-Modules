local v1 = game:GetService("Players")
local v_u_2 = require(v1.LocalPlayer.PlayerScripts.Modules.ViewModels["Energy Rifle"])
local v_u_3 = v1.LocalPlayer.PlayerScripts.Assets.Misc:WaitForChild("KeyBeamTracerEffect")
local v_u_4 = setmetatable({}, v_u_2)
v_u_4.__index = v_u_4
function v_u_4.new(...) -- name: new
	-- upvalues: (copy) v_u_2, (copy) v_u_4
	local v5 = v_u_2.new(...)
	local v6 = v_u_4
	local v7 = setmetatable(v5, v6)
	v7:_Init()
	return v7
end
function v_u_4.GetTracerTemplate(_) -- name: GetTracerTemplate
	-- upvalues: (copy) v_u_3
	return v_u_3
end
function v_u_4.PlayAimSound(p8, p9) -- name: PlayAimSound
	p8:CreateSound("rbxassetid://96253147006478", 0.375, 2 + (p9 and 0.1 or 0), true, 5)
end
function v_u_4._Init(_) -- name: _Init end
return v_u_4