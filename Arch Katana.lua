local v1 = game:GetService("Players")
local v_u_2 = require(v1.LocalPlayer.PlayerScripts.Modules.ViewModelParticlesLogic)
local v_u_3 = require(v1.LocalPlayer.PlayerScripts.Modules.ViewModels.Katana)
local v_u_4 = setmetatable({}, v_u_3)
v_u_4.__index = v_u_4
function v_u_4.new(...) -- name: new
	-- upvalues: (copy) v_u_3, (copy) v_u_4, (copy) v_u_2
	local v5 = v_u_3.new(...)
	local v6 = v_u_4
	local v7 = setmetatable(v5, v6)
	v7._particles_logic = v_u_2.new(v7)
	v7:_Init()
	return v7
end
function v_u_4.PlayDeflectHitSounds(p8) -- name: PlayDeflectHitSounds
	p8:CreateSound("rbxassetid://14776414133", 1.25, 1.5 + 0.5 * math.random(), true, 5)
	p8:CreateSound("rbxassetid://14776437962", 1, 0.9 + 0.2 * math.random(), true, 5)
	p8:CreateSound("rbxassetid://82797934287631", 1, 0.9 + 0.2 * math.random(), true, 5)
end
function v_u_4.Unequip(p9, ...) -- name: Unequip
	-- upvalues: (copy) v_u_3
	p9._particles_logic:CancelEffect()
	v_u_3.Unequip(p9, ...)
end
function v_u_4.Destroy(p10) -- name: Destroy
	-- upvalues: (copy) v_u_3
	p10._particles_logic:Destroy()
	v_u_3.Destroy(p10)
end
function v_u_4._Init(p_u_11) -- name: _Init
	p_u_11.Equipped:Connect(function(p12)
		-- upvalues: (copy) p_u_11
		p_u_11._particles_logic:PlayEffect(0, p12 and 0 or 0.5)
	end)
end
return v_u_4