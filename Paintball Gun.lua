local v1 = game:GetService("ReplicatedStorage")
local v2 = game:GetService("Players")
local v_u_3 = require(v1.Modules.BetterDebris)
local v_u_4 = require(v1.Modules.Utility)
local v_u_5 = require(v2.LocalPlayer.PlayerScripts.Modules:WaitForChild("ClientReplicatedClasses"):WaitForChild("ClientFighter"):WaitForChild("ClientItem"):WaitForChild("ClientViewModel"))
local v_u_6 = v2.LocalPlayer.PlayerScripts.Assets.Misc:WaitForChild("PaintGrenadeExplosionEffect"):WaitForChild("Attachment")
local v_u_7 = setmetatable({}, v_u_5)
v_u_7.__index = v_u_7
function v_u_7.new(...) -- name: new
	-- upvalues: (copy) v_u_5, (copy) v_u_7
	local v8 = v_u_5.new(...)
	local v9 = v_u_7
	local v10 = setmetatable(v8, v9)
	v10._last_splat_sound = 0
	v10:_Init()
	return v10
end
function v_u_7.GetPaintballColor(_) -- name: GetPaintballColor
	return Color3.fromHSV(math.random(), 0.75, 1)
end
function v_u_7.PlaySplatSound(p11, p_u_12) -- name: PlaySplatSound
	-- upvalues: (copy) v_u_4
	local v_u_13 = tick() - p11._last_splat_sound < 0.001
	p11._last_splat_sound = tick()
	local function v14() -- name: play_sound
		-- upvalues: (ref) v_u_4, (copy) v_u_13, (copy) p_u_12
		v_u_4:CreateSound("rbxassetid://16835701807", 0.5 * (v_u_13 and 0.5 or 1), 1 + 0.4 * math.random(), p_u_12, true, 1)
	end
	if v_u_13 then
		task.delay(0.25 * math.random(), v14)
	else
		v_u_4:CreateSound("rbxassetid://16835701807", 0.5 * (v_u_13 and 0.5 or 1), 1 + 0.4 * math.random(), p_u_12, true, 1)
	end
end
function v_u_7.CustomImpactMarker(_, _) -- name: CustomImpactMarker end
function v_u_7.ExplosionEffect(p_u_15, p16, p17) -- name: ExplosionEffect
	-- upvalues: (copy) v_u_3, (copy) v_u_4, (copy) v_u_6
	local v18 = Instance.new("Part")
	v18.CanCollide = false
	v18.CanQuery = false
	v18.Anchored = true
	v18.Transparency = 1
	v18.CFrame = CFrame.new(p16)
	v18.Parent = workspace
	v_u_3:AddItem(v18, 5)
	v_u_4:CreateSound("rbxassetid://13455969017", 0.25, 1.4 + 0.2 * math.random(), v18, true, 10)
	v_u_4:CreateSound("rbxassetid://102872919640755", 1.5, 0.9 + 0.2 * math.random(), v18, true, 10)
	local v19 = v_u_6:Clone()
	for _, v20 in pairs(v19:GetChildren()) do
		if not v20:IsA("ParticleEmitter") then
			continue
		end
		v_u_4:ScaleParticleEmitter(v20, p17 / 18)
	end
	v19.Parent = v18
	v_u_4:PlayParticles(v19)
	local v21 = p16 + workspace.CurrentCamera.CFrame.LookVector * -3
	local v22 = p_u_15.ClientItem.ClientFighter:GetRaycastWhitelist()
	local v_u_23 = {
		["IsFromPaintGrenade"] = true
	}
	for v24 = 1, 4 do
		for v25 = 1, 4 do
			local v_u_26 = v_u_4:Raycast(v21, v21 + (CFrame.Angles(0, 6.283185307179586 * (v24 / 4 + 0.2617993877991494 * math.random()), 0) * CFrame.Angles(6.283185307179586 * (v25 / 4 + 0.2617993877991494 * math.random()), 0, 0)).LookVector * p17, p17, v22, Enum.RaycastFilterType.Include)
			for _ = 1, 2 do
				task.delay(0.25 * math.random(), function()
					-- upvalues: (copy) p_u_15, (copy) v_u_26, (copy) v_u_23
					if not p_u_15._destroyed then
						local v27 = { v_u_26 }
						p_u_15.ClientItem:_TryImpactMarkers(v27, v_u_23)
					end
				end)
			end
		end
	end
end
function v_u_7._Init(_) -- name: _Init end
return v_u_7