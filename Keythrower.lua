local v1 = game:GetService("Players")
local v_u_2 = require(v1.LocalPlayer.PlayerScripts.Controllers.WrapController)
local v_u_3 = require(v1.LocalPlayer.PlayerScripts.Modules.ViewModels.Flamethrower)
local v_u_4 = setmetatable({}, v_u_3)
v_u_4.__index = v_u_4
function v_u_4.new(...) -- name: new
	-- upvalues: (copy) v_u_3, (copy) v_u_4
	local v5 = v_u_3.new(...)
	local v6 = v_u_4
	local v7 = setmetatable(v5, v6)
	v7._inspect_fire_effect_hash = 0
	v7:_Init()
	return v7
end
function v_u_4.Destroy(p8) -- name: Destroy
	-- upvalues: (copy) v_u_3
	p8._inspect_fire_effect_hash = p8._inspect_fire_effect_hash + 1
	v_u_3.Destroy(p8)
end
function v_u_4._CreateFlameSoundEffects(p9) -- name: _CreateFlameSoundEffects
	return { p9:CreateSound("rbxassetid://17209245734", 1, 1, true), p9:CreateSound("rbxassetid://129124742663895", 2.25, 2, true) }
end
function v_u_4._InspectFireEffect(p10) -- name: _InspectFireEffect
	p10._inspect_fire_effect_hash = p10._inspect_fire_effect_hash + 1
	local v11 = p10._inspect_fire_effect_hash
	wait(2.9)
	if p10._inspect_fire_effect_hash == v11 then
		p10:SetFlameParticlesEnabled(true)
		local v12 = p10._flame_particles_hash
		wait(0.2)
		if p10._flame_particles_hash == v12 then
			p10:SetFlameParticlesEnabled(false)
		end
	else
		return
	end
end
function v_u_4._Setup(p13) -- name: _Setup
	-- upvalues: (copy) v_u_2
	v_u_2:ApplyWrap(v_u_2:RecordOriginalWrapProperties(p13._flame_particles), p13.ClientItem:GetWrap(), true)
end
function v_u_4._Init(p_u_14) -- name: _Init
	p_u_14.AnimationPlayed:Connect(function(p15)
		-- upvalues: (copy) p_u_14
		if p15 == "Inspect" then
			p_u_14:_InspectFireEffect()
		end
	end)
	p_u_14.Unequipped:Connect(function()
		-- upvalues: (copy) p_u_14
		local v16 = p_u_14
		v16._inspect_fire_effect_hash = v16._inspect_fire_effect_hash + 1
	end)
	task.defer(function()
		-- upvalues: (copy) p_u_14
		p_u_14.ClientItem.Airblasted:Connect(function()
			-- upvalues: (ref) p_u_14
			local v17 = p_u_14
			v17._inspect_fire_effect_hash = v17._inspect_fire_effect_hash + 1
		end)
	end)
	p_u_14:_Setup()
end
return v_u_4