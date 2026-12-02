local v1 = game:GetService("Players")
local v_u_2 = require(v1.LocalPlayer.PlayerScripts.Modules.ViewModels.Katana)
local v_u_3 = { "rbxassetid://78366036290786", "rbxassetid://94469349981552" }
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
function v_u_4.PlayDeflectHitSounds(p8) -- name: PlayDeflectHitSounds
	-- upvalues: (copy) v_u_3
	p8:CreateSound("rbxassetid://14776414133", 1, 1.5 + 0.5 * math.random(), true, 5)
	p8:CreateSound("rbxassetid://14776437962", 0.75, 0.9 + 0.2 * math.random(), true, 5)
	p8:CreateSound(v_u_3[math.random(#v_u_3)], 1.25, 1 + 0.25 * math.random(), true, 5)
end
function v_u_4._Init(_) -- name: _Init end
return v_u_4