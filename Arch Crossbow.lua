local v1 = game:GetService("Players")
local v_u_2 = require(v1.LocalPlayer.PlayerScripts.Modules.ViewModelParticlesLogic)
local v_u_3 = require(v1.LocalPlayer.PlayerScripts.Modules.ViewModels.BaseCrossbow)
local v_u_4 = ColorSequence.new(Color3.fromRGB(8, 255, 152))
local v_u_5 = setmetatable({}, v_u_3)
v_u_5.__index = v_u_5
function v_u_5.new(...) -- name: new
	-- upvalues: (copy) v_u_3, (copy) v_u_5, (copy) v_u_2
	local v6 = v_u_3.new(...)
	local v7 = v_u_5
	local v8 = setmetatable(v6, v7)
	v8.ShouldPlayReloadAnimationInstantly = true
	v8._particles_logic = v_u_2.new(v8)
	v8._is_empty = nil
	v8:_Init()
	return v8
end
function v_u_5.GetFriendlyTracerColor(_) -- name: GetFriendlyTracerColor
	-- upvalues: (copy) v_u_4
	return v_u_4
end
function v_u_5.Unequip(p9, ...) -- name: Unequip
	-- upvalues: (copy) v_u_3
	p9._particles_logic:CancelEffect()
	v_u_3.Unequip(p9, ...)
end
function v_u_5.Destroy(p10) -- name: Destroy
	-- upvalues: (copy) v_u_3
	p10._particles_logic:Destroy()
	v_u_3.Destroy(p10)
end
function v_u_5._UpdateDefaultAnimationsFromAmmo(p11) -- name: _UpdateDefaultAnimationsFromAmmo
	local v12 = p11.ClientItem:Get("Ammo")
	p11.ClientItem:Get("AmmoReserve")
	local v13 = v12 <= 0
	if v13 ~= p11._is_empty then
		p11._is_empty = v13
		p11:ChangeInspectAnimation("Inspect" .. (p11._is_empty and "Empty" or ""))
	end
end
function v_u_5._Init(p_u_14) -- name: _Init
	p_u_14.Equipped:Connect(function(p15)
		-- upvalues: (copy) p_u_14
		p_u_14._particles_logic:PlayEffect(0, p15 and 0 or 0.7)
	end)
	p_u_14.ClientItem:GetDataChangedSignal("AmmoReserve"):Connect(function()
		-- upvalues: (copy) p_u_14
		p_u_14:_UpdateDefaultAnimationsFromAmmo()
	end)
	p_u_14.ClientItem:GetDataChangedSignal("Ammo"):Connect(function()
		-- upvalues: (copy) p_u_14
		p_u_14:_UpdateDefaultAnimationsFromAmmo()
	end)
	p_u_14:_UpdateDefaultAnimationsFromAmmo()
	p_u_14:_RegisterAmmoVisual(p_u_14.ItemModel:WaitForChild("Arrow"):WaitForChild("MeshPart"))
	p_u_14:_RegisterAmmoVisual(p_u_14.ItemModel:WaitForChild("Arrow"):WaitForChild("MeshPart"):WaitForChild("Attachment"):WaitForChild("arrow"))
end
return v_u_5