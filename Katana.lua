local v1 = game:GetService("ReplicatedStorage")
local v2 = game:GetService("Players")
local v_u_3 = require(v1.Modules.Utility)
local v_u_4 = require(v2.LocalPlayer.PlayerScripts.Controllers:WaitForChild("WrapController"))
local v_u_5 = require(v2.LocalPlayer.PlayerScripts.Modules:WaitForChild("ClientReplicatedClasses"):WaitForChild("ClientFighter"):WaitForChild("ClientItem"):WaitForChild("ClientViewModel"))
local v_u_6 = v2.LocalPlayer.PlayerScripts.Assets.Misc.DeflectActiveEffects
local v_u_7 = v2.LocalPlayer.PlayerScripts.Assets.Misc.DeflectHitEffects
local v_u_8 = setmetatable({}, v_u_5)
v_u_8.__index = v_u_8
function v_u_8.new(...) -- name: new
	-- upvalues: (copy) v_u_5, (copy) v_u_8
	local v9 = v_u_5.new(...)
	local v10 = v_u_8
	local v11 = setmetatable(v9, v10)
	v11._deflect_hit_attachment = nil
	v11._deflect_active_attachment = nil
	v11._deflect_active_attachment_not_local = nil
	v11:_Init()
	return v11
end
function v_u_8.PlayDeflectActiveParticles(p12) -- name: PlayDeflectActiveParticles
	-- upvalues: (copy) v_u_3
	v_u_3:PlayParticles(p12._deflect_active_attachment)
	if not p12.ClientItem.ClientFighter:Get("IsSpectating") then
		local v13 = p12._deflect_active_attachment_not_local
		local v14
		if p12.ClientItem.ClientFighter.Entity then
			v14 = p12.ClientItem.ClientFighter.Entity.RootPart or nil
		else
			v14 = nil
		end
		v13.Parent = v14
		v_u_3:PlayParticles(p12._deflect_active_attachment_not_local)
	end
end
function v_u_8.PlayDeflectHitParticles(p15) -- name: PlayDeflectHitParticles
	-- upvalues: (copy) v_u_3
	v_u_3:PlayParticles(p15._deflect_hit_attachment)
end
function v_u_8.PlayDeflectHitSounds(p16) -- name: PlayDeflectHitSounds
	p16:CreateSound("rbxassetid://14776414133", 1.25, 1.5 + 0.5 * math.random(), true, 5)
	p16:CreateSound("rbxassetid://14776437962", 1, 0.9 + 0.2 * math.random(), true, 5)
end
function v_u_8.ClearDeflectActiveParticles(p17) -- name: ClearDeflectActiveParticles
	for _, v18 in pairs(p17._deflect_active_attachment_not_local:GetDescendants()) do
		if not v18:IsA("ParticleEmitter") then
			continue
		end
		v18:Clear()
	end
end
function v_u_8.Destroy(p19) -- name: Destroy
	-- upvalues: (copy) v_u_5
	p19._deflect_active_attachment_not_local:Destroy()
	v_u_5.Destroy(p19)
end
function v_u_8._Setup(p20) -- name: _Setup
	-- upvalues: (copy) v_u_7, (copy) v_u_6, (copy) v_u_4
	p20._deflect_hit_attachment = p20.ItemModel:FindFirstChild("_katana_deflect_hit", true)
	p20._deflect_active_attachment = p20.ItemModel:FindFirstChild("_katana_deflect_active", true)
	local v21 = {}
	if p20._deflect_hit_attachment then
		for _, v22 in pairs((v_u_7:FindFirstChild(p20.Name) or v_u_7.Default).Attachment:GetChildren()) do
			local v23 = v22:Clone()
			v23.Parent = p20._deflect_hit_attachment
			table.insert(v21, v23)
		end
	end
	if p20._deflect_active_attachment then
		local v24 = v_u_6:FindFirstChild(p20.Name) or v_u_6.Default
		for _, v25 in pairs(v24.Attachment:GetChildren()) do
			local v26 = v25:Clone()
			v26.Parent = p20._deflect_active_attachment
			table.insert(v21, v26)
		end
		p20._deflect_active_attachment_not_local = Instance.new("Attachment")
		p20._deflect_active_attachment_not_local.Name = "_katana_deflect_active_not_local"
		for _, v27 in pairs(v24.NotLocal:GetChildren()) do
			local v28 = v27:Clone()
			v28.Parent = p20._deflect_active_attachment_not_local
			table.insert(v21, v28)
		end
	end
	v_u_4:ApplyWrap(v_u_4:RecordOriginalWrapProperties(v21), p20.ClientItem:GetWrap(), true)
end
function v_u_8._Init(p29) -- name: _Init
	p29:_Setup()
end
return v_u_8