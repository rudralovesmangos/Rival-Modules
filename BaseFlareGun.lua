local v1 = game:GetService("ReplicatedStorage")
local v_u_2 = game:GetService("Players")
local v_u_3 = require(v1.Modules.Utility)
local v_u_4 = require(v_u_2.LocalPlayer.PlayerScripts.Modules:WaitForChild("ClientReplicatedClasses"):WaitForChild("ClientFighter"):WaitForChild("ClientItem"):WaitForChild("ClientViewModel"))
local v_u_5 = setmetatable({}, v_u_4)
v_u_5.__index = v_u_5
function v_u_5.new(...) -- name: new
	-- upvalues: (copy) v_u_4, (copy) v_u_5
	local v6 = v_u_4.new(...)
	local v7 = v_u_5
	local v8 = setmetatable(v6, v7)
	v8._ammo_visuals = {}
	v8:_Init()
	return v8
end
function v_u_5._UpdateAmmoVisual(p9) -- name: _UpdateAmmoVisual
	local v10 = p9.ClientItem:Get("Ammo") > 0 and 0 or 1
	for v11 in pairs(p9._ammo_visuals) do
		p9:_LocalTransparencyModifier(v11, "AmmoVisual", v10)
	end
end
function v_u_5._RegisterAmmoVisual(p12, p13) -- name: _RegisterAmmoVisual
	p12._ammo_visuals[p13] = true
end
function v_u_5._RegisterDefaultAmmoVisuals(p14) -- name: _RegisterDefaultAmmoVisuals
	for _, v15 in pairs(p14.ItemModel:WaitForChild("Shell"):GetChildren()) do
		if not v15:IsA("BasePart") then
			continue
		end
		p14:_RegisterAmmoVisual(v15)
	end
end
function v_u_5._Init(p_u_16) -- name: _Init
	-- upvalues: (copy) v_u_2, (copy) v_u_3
	p_u_16.ClientItem:GetDataChangedSignal("Ammo"):Connect(function()
		-- upvalues: (copy) p_u_16
		p_u_16:_UpdateAmmoVisual()
	end)
	task.defer(function()
		-- upvalues: (copy) p_u_16, (ref) v_u_2, (ref) v_u_3
		p_u_16.ClientItem.ProjectileShot:Connect(function(_, p17)
			-- upvalues: (ref) p_u_16, (ref) v_u_2, (ref) v_u_3
			local v18 = p_u_16.ClientItem.ClientFighter.Player:GetAttribute("TeamID")
			local v19 = not p_u_16.ClientItem.ClientFighter.IsLocalPlayer
			if v19 then
				v19 = not v18 or v18 ~= v_u_2.LocalPlayer:GetAttribute("TeamID")
			end
			local v20 = v19 and Color3.fromRGB(255, 0, 0) or Color3.fromRGB(47, 255, 0)
			local v21, v22, v23 = v20:ToHSV()
			local v24 = Color3.fromHSV(v21, v22 * 0.875, v23)
			for _, v25 in pairs(p17:GetDescendants()) do
				if v25:GetAttribute("IgnoreRecolor") then
					continue
				end
				local v26 = v25:GetAttribute("IsDangerParticle") and v20 and v20 or v24
				if v25:IsA("ParticleEmitter") or v25:IsA("Trail") then
					v25.Color = ColorSequence.new(v26)
				else
					if not v25:IsA("Light") then
						continue
					end
					v25.Color = v26
				end
			end
			v_u_3:CreateSound("rbxassetid://17331783148", 1.25, 1, p17.Primary, true).Looped = true
		end)
	end)
	p_u_16:_UpdateAmmoVisual()
end
return v_u_5