local v1 = game:GetService("Players")
local v_u_2 = require(v1.LocalPlayer.PlayerScripts.Modules.ViewModels.Flamethrower)
local v_u_3 = setmetatable({}, v_u_2)
v_u_3.__index = v_u_3
function v_u_3.new(...) -- name: new
	-- upvalues: (copy) v_u_2, (copy) v_u_3
	local v4 = v_u_2.new(...)
	local v5 = v_u_3
	local v6 = setmetatable(v4, v5)
	v6._inspect_fire_effect_hash = 0
	v6:_Init()
	return v6
end
function v_u_3.Destroy(p7) -- name: Destroy
	-- upvalues: (copy) v_u_2
	p7._inspect_fire_effect_hash = p7._inspect_fire_effect_hash + 1
	v_u_2.Destroy(p7)
end
function v_u_3._CreateFlameSoundEffects(p8) -- name: _CreateFlameSoundEffects
	return { p8:CreateSound("rbxassetid://17209245734", 0.5, 1.5, true), p8:CreateSound("rbxassetid://85294603652818", 1.5, 1, true) }
end
function v_u_3._InspectFireEffect(p9) -- name: _InspectFireEffect
	p9._inspect_fire_effect_hash = p9._inspect_fire_effect_hash + 1
	local v10 = p9._inspect_fire_effect_hash
	wait(1.7)
	if p9._inspect_fire_effect_hash == v10 then
		p9:SetFlameParticlesEnabled(true)
		local v11 = p9._flame_particles_hash
		wait(0.1)
		if p9._flame_particles_hash == v11 then
			p9:SetFlameParticlesEnabled(false)
		end
		wait(0.2)
		if p9._inspect_fire_effect_hash == v10 then
			p9:SetFlameParticlesEnabled(true)
			local v12 = p9._flame_particles_hash
			wait(0.1)
			if p9._flame_particles_hash == v12 then
				p9:SetFlameParticlesEnabled(false)
			end
		end
	else
		return
	end
end
function v_u_3._Init(p_u_13) -- name: _Init
	p_u_13.AnimationPlayed:Connect(function(p14)
		-- upvalues: (copy) p_u_13
		if p14 == "Inspect" then
			p_u_13:_InspectFireEffect()
		end
	end)
	p_u_13.Unequipped:Connect(function()
		-- upvalues: (copy) p_u_13
		local v15 = p_u_13
		v15._inspect_fire_effect_hash = v15._inspect_fire_effect_hash + 1
	end)
	task.defer(function()
		-- upvalues: (copy) p_u_13
		p_u_13.ClientItem.Airblasted:Connect(function()
			-- upvalues: (ref) p_u_13
			local v16 = p_u_13
			v16._inspect_fire_effect_hash = v16._inspect_fire_effect_hash + 1
		end)
	end)
end
return v_u_3