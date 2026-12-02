local v1 = game:GetService("Players")
local v_u_2 = require(v1.LocalPlayer.PlayerScripts.Modules:WaitForChild("ClientReplicatedClasses"):WaitForChild("ClientFighter"):WaitForChild("ClientItem"):WaitForChild("ClientViewModel"))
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
function v_u_3.HideHookSubModel(p7, p8) -- name: HideHookSubModel
	p7:HideSubModel("Hook", p8)
end
function v_u_3.PlayShootSounds(p9) -- name: PlayShootSounds
	p9:CreateSound("rbxassetid://92178332551602", 1, 0.9 + 0.2 * math.random(), true, 5)
end
function v_u_3.PlayPullSounds(p10) -- name: PlayPullSounds
	p10:CreateSound("rbxassetid://105623111691289", 1.25, 0.9 + 0.2 * math.random(), true, 5)
end
function v_u_3._Init(_) -- name: _Init end
return v_u_3