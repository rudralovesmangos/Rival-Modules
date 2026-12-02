local v1 = game:GetService("Players")
local v_u_2 = require(v1.LocalPlayer.PlayerScripts.Modules.ViewModels.BaseFlareGun)
local v_u_3 = setmetatable({}, v_u_2)
v_u_3.__index = v_u_3
function v_u_3.new(...) -- name: new
	-- upvalues: (copy) v_u_2, (copy) v_u_3
	local v4 = v_u_2.new(...)
	local v5 = v_u_3
	local v6 = setmetatable(v4, v5)
	v6._is_empty = nil
	v6:_Init()
	return v6
end
function v_u_3._UpdateAmmoContext(p7) -- name: _UpdateAmmoContext
	local v8 = p7.ClientItem:Get("Ammo") <= 0
	if v8 ~= p7._is_empty then
		p7._is_empty = v8
		local v9 = p7._is_empty and "Empty" or ""
		p7:ChangeEquipAnimation("Equip" .. v9)
		p7:ChangeIdleAnimation("Idle" .. v9)
		p7:ChangeSprintAnimation("Sprint" .. v9)
		p7:ChangeInspectAnimation("Inspect" .. v9)
	end
end
function v_u_3._Init(p_u_10) -- name: _Init
	p_u_10.ClientItem:GetDataChangedSignal("Ammo"):Connect(function()
		-- upvalues: (copy) p_u_10
		p_u_10:_UpdateAmmoContext()
	end)
	p_u_10:_UpdateAmmoContext()
	p_u_10:_RegisterDefaultAmmoVisuals()
end
return v_u_3