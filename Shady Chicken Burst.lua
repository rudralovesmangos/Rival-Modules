local v1 = game:GetService("Players")
local v_u_2 = require(v1.LocalPlayer.PlayerScripts.Modules.ViewModels["Burst Rifle"])
local v_u_3 = setmetatable({}, v_u_2)
v_u_3.__index = v_u_3
function v_u_3.new(...) -- name: new
	-- upvalues: (copy) v_u_2, (copy) v_u_3
	local v4 = v_u_2.new(...)
	local v5 = v_u_3
	local v6 = setmetatable(v4, v5)
	v6._mouth_open_count = 0
	v6._mouth_open_part = v6.ItemModel:WaitForChild("Body"):WaitForChild("MouthOpen")
	v6._mouth_closed_part = v6.ItemModel:WaitForChild("Body"):WaitForChild("MouthClosed")
	v6:_Init()
	return v6
end
function v_u_3._SetMouthLTM(p7, p8, p9) -- name: _SetMouthLTM
	p7:_LocalTransparencyModifier(p8, "MouthShoot", p9)
	for _, v10 in pairs(p8:GetDescendants()) do
		p7:_LocalTransparencyModifier(v10, "MouthShoot", p9)
	end
end
function v_u_3._UpdateMouthLTMs(p11, p12) -- name: _UpdateMouthLTMs
	p11:_SetMouthLTM(p11._mouth_open_part, p12 and 1 or 0)
	p11:_SetMouthLTM(p11._mouth_closed_part, p12 and 0 or 1)
end
function v_u_3._IncrementMouthOpenCount(p13, p14) -- name: _IncrementMouthOpenCount
	p13._mouth_open_count = p13._mouth_open_count + p14
	p13:_SetMouthLTM(p13._mouth_open_part, p13._mouth_open_count == 0 and 1 or 0)
	p13:_SetMouthLTM(p13._mouth_closed_part, p13._mouth_open_count == 0 and 0 or 1)
end
function v_u_3._UpdateWrap(p15) -- name: _UpdateWrap
	-- upvalues: (copy) v_u_2
	p15:_SetMouthLTM(p15._mouth_open_part, 0)
	p15:_SetMouthLTM(p15._mouth_closed_part, 0)
	v_u_2._UpdateWrap(p15)
	p15:_IncrementMouthOpenCount(0)
end
function v_u_3._Init(p_u_16) -- name: _Init
	task.defer(function()
		-- upvalues: (copy) p_u_16
		p_u_16.ClientItem.Shot:Connect(function()
			-- upvalues: (ref) p_u_16
			p_u_16:_IncrementMouthOpenCount(1)
			wait(0.2)
			p_u_16:_IncrementMouthOpenCount(-1)
		end)
	end)
	p_u_16._original_wrap_properties = nil
	p_u_16:_UpdateWrap()
	p_u_16:_IncrementMouthOpenCount(0)
end
return v_u_3