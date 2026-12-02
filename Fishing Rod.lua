local v1 = game:GetService("Players")
local v_u_2 = require(v1.LocalPlayer.PlayerScripts.Modules.ViewModels.Grappler)
local v_u_3 = setmetatable({}, v_u_2)
v_u_3.__index = v_u_3
function v_u_3.new(...) -- name: new
	-- upvalues: (copy) v_u_2, (copy) v_u_3
	local v4 = v_u_2.new(...)
	local v5 = v_u_3
	local v6 = setmetatable(v4, v5)
	v6._line_rope = v6.ItemModel:WaitForChild("Body"):WaitForChild("Grey"):WaitForChild("Attachment"):WaitForChild("RopeConstraint")
	v6:_Init()
	return v6
end
function v_u_3.PlayShootSounds(p7) -- name: PlayShootSounds
	p7:CreateSound("rbxassetid://71757681243259", 1.5, 0.9 + 0.2 * math.random(), true, 5)
end
function v_u_3.PlayPullSounds(p8) -- name: PlayPullSounds
	p8:CreateSound("rbxassetid://133299501943334", 1.5, 0.9 + 0.2 * math.random(), true, 5)
end
function v_u_3._UpdateLine(p9) -- name: _UpdateLine
	p9._line_rope.Enabled = not p9.ClientItem:Get("GrapplingHookPartActive")
end
function v_u_3._Init(p_u_10) -- name: _Init
	p_u_10.ClientItem:GetDataChangedSignal("GrapplingHookPartActive"):Connect(function()
		-- upvalues: (copy) p_u_10
		p_u_10:_UpdateLine()
	end)
	p_u_10:_UpdateLine()
end
return v_u_3