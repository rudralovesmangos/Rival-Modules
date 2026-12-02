local v1 = game:GetService("Players")
local v_u_2 = require(v1.LocalPlayer.PlayerScripts.Modules.ViewModels.BaseRevolver)
local v_u_3 = ColorSequence.new(Color3.fromRGB(53, 194, 255))
local v_u_4 = setmetatable({}, v_u_2)
v_u_4.__index = v_u_4
function v_u_4.new(...) -- name: new
	-- upvalues: (copy) v_u_2, (copy) v_u_4
	local v5 = v_u_2.new(...)
	local v6 = v_u_4
	local v7 = setmetatable(v5, v6)
	v7._is_empty = false
	v7:_Init()
	return v7
end
function v_u_4.GetFriendlyTracerColor(_) -- name: GetFriendlyTracerColor
	-- upvalues: (copy) v_u_3
	return v_u_3
end
function v_u_4._UpdateDefaultAnimationsFromAmmo(p8) -- name: _UpdateDefaultAnimationsFromAmmo
	local v9 = p8.ClientItem:Get("Ammo")
	p8.ClientItem:Get("AmmoReserve")
	local v10 = v9 <= 0
	if v10 ~= p8._is_empty then
		p8._is_empty = v10
		local v11 = p8._is_empty and "Empty" or ""
		p8:ChangeEquipAnimation("Equip" .. v11)
		p8:ChangeIdleAnimation("Idle" .. v11)
		p8:ChangeSprintAnimation("Sprint" .. v11)
		p8:ChangeInspectAnimation("Inspect" .. v11)
	end
end
function v_u_4._Init(p_u_12) -- name: _Init
	p_u_12.ClientItem:GetDataChangedSignal("AmmoReserve"):Connect(function()
		-- upvalues: (copy) p_u_12
		p_u_12:_UpdateDefaultAnimationsFromAmmo()
	end)
	p_u_12.ClientItem:GetDataChangedSignal("Ammo"):Connect(function()
		-- upvalues: (copy) p_u_12
		p_u_12:_UpdateDefaultAnimationsFromAmmo()
	end)
	p_u_12:_UpdateDefaultAnimationsFromAmmo()
end
return v_u_4