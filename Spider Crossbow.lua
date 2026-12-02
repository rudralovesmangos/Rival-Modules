local v1 = game:GetService("Players")
local v_u_2 = require(v1.LocalPlayer.PlayerScripts.Modules.ViewModels.BaseCrossbow)
local v_u_3 = ColorSequence.new(Color3.fromRGB(255, 0, 0))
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
function v_u_4.GetFriendlyTracerColor(_) -- name: GetFriendlyTracerColor
	-- upvalues: (copy) v_u_3
	return v_u_3
end
function v_u_4._Init(p8) -- name: _Init
	p8:_RegisterAmmoVisual(p8.ItemModel:WaitForChild("Arrow"):WaitForChild("Stick"))
	p8:_RegisterAmmoVisual(p8.ItemModel:WaitForChild("Arrow"):WaitForChild("Tip"))
end
return v_u_4