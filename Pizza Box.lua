local v1 = game:GetService("ReplicatedStorage")
local v2 = game:GetService("Players")
local v_u_3 = require(v1.Modules.BetterDebris)
local v_u_4 = require(v1.Modules.Utility)
local v_u_5 = require(v2.LocalPlayer.PlayerScripts.Modules.ViewModels.BaseSatchel)
local v_u_6 = v2.LocalPlayer.PlayerScripts.Assets.Misc:WaitForChild("PizzaExplosionEffect"):WaitForChild("Attachment")
local v_u_7 = setmetatable({}, v_u_5)
v_u_7.__index = v_u_7
function v_u_7.new(...) -- name: new
	-- upvalues: (copy) v_u_5, (copy) v_u_7
	local v8 = v_u_5.new(...)
	local v9 = v_u_7
	local v10 = setmetatable(v8, v9)
	v10._registered_ammo_visuals = {}
	local v11 = v10._charm_pivot_attachment
	if v11 then
		v11 = v10._charm_pivot_attachment.Parent
	end
	v10._charm_attachment_parent = v11
	v10:_Init()
	return v10
end
function v_u_7.ExplosionEffect(_, p12, p13) -- name: ExplosionEffect
	-- upvalues: (copy) v_u_3, (copy) v_u_4, (copy) v_u_6
	local v14 = Instance.new("Part")
	v14.CanCollide = false
	v14.CanQuery = false
	v14.Anchored = true
	v14.Transparency = 1
	v14.CFrame = CFrame.new(p12)
	v14.Parent = workspace
	v_u_3:AddItem(v14, 5)
	v_u_4:CreateSound("rbxassetid://13455969017", 0.4, 0.9 + 0.2 * math.random(), v14, true, 10)
	v_u_4:CreateSound("rbxassetid://74472565321499", 1.2, 1 + 0.2 * math.random(), v14, true, 10)
	local v15 = v_u_6:Clone()
	for _, v16 in pairs(v15:GetChildren()) do
		if not v16:IsA("ParticleEmitter") then
			continue
		end
		v_u_4:ScaleParticleEmitter(v16, p13 / 8)
	end
	v15.PointLight.Range = p13 * 2
	v15.Parent = v14
	v_u_4:PlayParticles(v15)
end
function v_u_7._UpdateAmmoVisual(p17) -- name: _UpdateAmmoVisual
	if not p17._destroyed then
		for v18, v19 in pairs(p17._registered_ammo_visuals) do
			local v20 = v19 <= p17.ClientItem:Get("Ammo")
			p17:_LocalTransparencyModifier(v18, "AmmoVisual", v20 and 0 or 1)
			if v19 ~= 1 or not p17._charm_pivot_attachment then
				continue
			end
			local v21 = p17._charm_pivot_attachment
			local v22
			if v20 then
				v22 = p17._charm_attachment_parent or nil
			else
				v22 = nil
			end
			v21.Parent = v22
		end
	end
end
function v_u_7._RegisterAmmoVisual(p23, p24, p25) -- name: _RegisterAmmoVisual
	p23._registered_ammo_visuals[p24] = p25
end
function v_u_7._Init(p_u_26) -- name: _Init
	p_u_26.ClientItem:GetDataChangedSignal("Ammo"):Connect(function()
		-- upvalues: (copy) p_u_26
		p_u_26:_UpdateAmmoVisual()
	end)
	p_u_26:_RegisterAmmoVisual(p_u_26.ItemModel:WaitForChild("Slice 1"):WaitForChild("MeshPart1"), 1)
	p_u_26:_RegisterAmmoVisual(p_u_26.ItemModel:WaitForChild("Slice 1"):WaitForChild("MeshPart2"), 1)
	p_u_26:_RegisterAmmoVisual(p_u_26.ItemModel:WaitForChild("Slice 1"):WaitForChild("MeshPart3"), 1)
	p_u_26:_RegisterAmmoVisual(p_u_26.ItemModel:WaitForChild("Slice 1"):WaitForChild("MeshPart4"), 1)
	p_u_26:_RegisterAmmoVisual(p_u_26.ItemModel:WaitForChild("Slice 2"):WaitForChild("MeshPart1"), 2)
	p_u_26:_RegisterAmmoVisual(p_u_26.ItemModel:WaitForChild("Slice 2"):WaitForChild("MeshPart2"), 2)
	p_u_26:_RegisterAmmoVisual(p_u_26.ItemModel:WaitForChild("Slice 2"):WaitForChild("MeshPart3"), 2)
	p_u_26:_RegisterAmmoVisual(p_u_26.ItemModel:WaitForChild("Slice 2"):WaitForChild("MeshPart4"), 2)
	p_u_26:_RegisterAmmoVisual(p_u_26.ItemModel:WaitForChild("Slice 3"):WaitForChild("MeshPart1"), 3)
	p_u_26:_RegisterAmmoVisual(p_u_26.ItemModel:WaitForChild("Slice 3"):WaitForChild("MeshPart2"), 3)
	p_u_26:_RegisterAmmoVisual(p_u_26.ItemModel:WaitForChild("Slice 3"):WaitForChild("MeshPart3"), 3)
	p_u_26:_RegisterAmmoVisual(p_u_26.ItemModel:WaitForChild("Slice 3"):WaitForChild("MeshPart4"), 3)
end
return v_u_7