local v1 = game:GetService("Players")
local v_u_2 = require(v1.LocalPlayer.PlayerScripts.Modules.ViewModels.Katana)
local v_u_3 = setmetatable({}, v_u_2)
v_u_3.__index = v_u_3
function v_u_3.new(...) -- name: new
	-- upvalues: (copy) v_u_2, (copy) v_u_3
	local v4 = v_u_2.new(...)
	local v5 = v_u_3
	local v6 = setmetatable(v4, v5)
	v6._equip_effect_hash = 0
	v6._blade = v6.ItemModel:WaitForChild("Body"):WaitForChild("Blade")
	v6:_Init()
	return v6
end
function v_u_3.PlayDeflectHitSounds(p7) -- name: PlayDeflectHitSounds
	p7:CreateSound("rbxassetid://17640978084", 1.75, 0.9 + 0.2 * math.random(), true, 5)
end
function v_u_3.Unequip(p8, ...) -- name: Unequip
	-- upvalues: (copy) v_u_2
	p8._equip_effect_hash = p8._equip_effect_hash + 1
	v_u_2.Unequip(p8, ...)
end
function v_u_3.Destroy(p9) -- name: Destroy
	-- upvalues: (copy) v_u_2
	p9._equip_effect_hash = p9._equip_effect_hash + 1
	v_u_2.Destroy(p9)
end
function v_u_3._EquipEffect(p10, p11) -- name: _EquipEffect
	p10._equip_effect_hash = p10._equip_effect_hash + 1
	local v12 = p10._equip_effect_hash
	p10:_LocalTransparencyModifier(p10._blade, "EquipEffect", 1)
	if not p11 then
		wait(0.4)
	end
	if p10._equip_effect_hash == v12 then
		p10:CreateSound("rbxassetid://17641562119", 1.5, 1, true, 5)
		p10:_LocalTransparencyModifier(p10._blade, "EquipEffect", 0)
	end
end
function v_u_3._Init(p_u_13) -- name: _Init
	p_u_13.Equipped:Connect(function(p14)
		-- upvalues: (copy) p_u_13
		p_u_13:_EquipEffect(p14)
	end)
end
return v_u_3