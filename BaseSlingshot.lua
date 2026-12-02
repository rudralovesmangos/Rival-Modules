local v1 = game:GetService("Players")
local v_u_2 = require(v1.LocalPlayer.PlayerScripts.Modules:WaitForChild("ClientReplicatedClasses"):WaitForChild("ClientFighter"):WaitForChild("ClientItem"):WaitForChild("ClientViewModel"))
local v_u_3 = setmetatable({}, v_u_2)
v_u_3.__index = v_u_3
function v_u_3.new(...) -- name: new
	-- upvalues: (copy) v_u_2, (copy) v_u_3
	local v4 = v_u_2.new(...)
	local v5 = v_u_3
	local v6 = setmetatable(v4, v5)
	v6._registered_ammo_visuals = {}
	v6._visibility_delayed = nil
	v6:_Init()
	return v6
end
function v_u_3._UpdateBall(p7) -- name: _UpdateBall
	if p7._destroyed then
		return
	else
		local v8 = p7.ClientItem:Get("Ammo") > 0 and true or p7:IsAnimationPlaying("Reload")
		if v8 and not p7._visibility_delayed then
			p7._visibility_delayed = true
			wait(0.1)
			p7:_UpdateBall()
		else
			for _ in pairs(p7._registered_ammo_visuals) do
				p7:_LocalTransparencyModifier(p7._sphere, "AmmoVisual", v8 and 0 or 1)
			end
			p7._visibility_delayed = nil
		end
	end
end
function v_u_3._RegisterAmmoVisual(p9, p10) -- name: _RegisterAmmoVisual
	p9._registered_ammo_visuals[p10] = true
	task.spawn(p9._UpdateBall, p9)
end
function v_u_3._RegisterDefaultAmmoVisuals(p11) -- name: _RegisterDefaultAmmoVisuals
	p11:_RegisterAmmoVisual(p11.ItemModel:WaitForChild("Ball"):WaitForChild("Sphere"))
end
function v_u_3._Init(p_u_12) -- name: _Init
	p_u_12.ClientItem:GetDataChangedSignal("Ammo"):Connect(function()
		-- upvalues: (copy) p_u_12
		p_u_12:_UpdateBall()
	end)
	p_u_12.AnimationPlayed:Connect(function(p13)
		-- upvalues: (copy) p_u_12
		if p13 == "Reload" then
			p_u_12:_UpdateBall()
		end
	end)
	p_u_12.AnimationStopped:Connect(function(p14)
		-- upvalues: (copy) p_u_12
		if p14 == "Reload" then
			p_u_12:_UpdateBall()
		end
	end)
	task.spawn(p_u_12._UpdateBall, p_u_12)
end
return v_u_3