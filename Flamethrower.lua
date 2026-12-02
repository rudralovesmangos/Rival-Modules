local v1 = game:GetService("ReplicatedStorage")
local v2 = game:GetService("Players")
local v_u_3 = require(v1.Modules.BetterDebris)
local v_u_4 = require(v1.Modules.Utility)
local v_u_5 = require(v2.LocalPlayer.PlayerScripts.Modules:WaitForChild("ClientReplicatedClasses"):WaitForChild("ClientFighter"):WaitForChild("ClientItem"):WaitForChild("ClientViewModel"))
local v_u_6 = v2.LocalPlayer.PlayerScripts.Assets.Misc:WaitForChild("FlamethrowerAirblasts")
local v_u_7 = v2.LocalPlayer.PlayerScripts.Assets.Misc:WaitForChild("FlamethrowerFlames")
local v_u_8 = setmetatable({}, v_u_5)
v_u_8.__index = v_u_8
function v_u_8.new(...) -- name: new
	-- upvalues: (copy) v_u_5, (copy) v_u_8
	local v9 = v_u_5.new(...)
	local v10 = v_u_8
	local v11 = setmetatable(v9, v10)
	v11._flame_particles = {}
	v11._flame_particles_hash = 0
	v11._flame_sounds = nil
	v11._flame_particles_enabled_count = 0
	v11._flame_particles_enabled = false
	v11:_Init()
	return v11
end
function v_u_8.SetFlameParticlesEnabled(p_u_12, p13) -- name: SetFlameParticlesEnabled
	-- upvalues: (copy) v_u_4
	p_u_12._flame_particles_enabled_count = p_u_12._flame_particles_enabled_count + (p13 and 1 or -1)
	local v14 = p_u_12._flame_particles_enabled_count > 0
	if v14 == p_u_12._flame_particles_enabled then
		return
	else
		p_u_12._flame_particles_enabled = v14
		p_u_12._flame_particles_hash = p_u_12._flame_particles_hash + 1
		local v_u_15 = p_u_12._flame_particles_hash
		for _, v_u_16 in pairs(p_u_12._flame_particles) do
			if v_u_16:IsA("ParticleEmitter") then
				v_u_16.Enabled = p_u_12._flame_particles_enabled
			else
				if not v_u_16:IsA("Light") then
					continue
				end
				if p_u_12._flame_particles_enabled then
					v_u_16.Brightness = 10
				else
					task.spawn(v_u_4.RenderstepForLoop, v_u_4, 0, 100, 10, function(p17)
						-- upvalues: (copy) v_u_15, (copy) p_u_12, (copy) v_u_16
						if v_u_15 ~= p_u_12._flame_particles_hash then
							return true
						end
						v_u_16.Brightness = 20 * (1 - p17 / 100)
					end)
				end
			end
		end
		if p_u_12._flame_particles_enabled then
			p_u_12:PlayFlameSoundEffect()
		else
			p_u_12:StopFlameSoundEffect()
		end
	end
end
function v_u_8.PlayFlameSoundEffect(p18, _) -- name: PlayFlameSoundEffect
	p18:StopFlameSoundEffect(false)
	p18._flame_sounds = p18._flame_sounds or p18:_CreateFlameSoundEffects()
	for _, v19 in pairs(p18._flame_sounds) do
		v19.Looped = true
	end
end
function v_u_8.StopFlameSoundEffect(p20, _) -- name: StopFlameSoundEffect
	-- upvalues: (copy) v_u_4
	local v_u_21 = p20._flame_sounds
	if v_u_21 then
		v_u_21 = v_u_4:CloneTable(p20._flame_sounds)
	end
	p20._flame_sounds = nil
	if v_u_21 and #v_u_21 ~= 0 then
		local v_u_22 = {}
		for _, v23 in pairs(v_u_21) do
			v_u_22[v23] = v23.Volume
		end
		task.spawn(v_u_4.RenderstepForLoop, v_u_4, 0, 100, 4, function(p24)
			-- upvalues: (copy) v_u_21, (copy) v_u_22
			for _, v25 in pairs(v_u_21) do
				v25.Volume = v_u_22[v25] * (1 - p24 / 100)
			end
		end)
	end
end
function v_u_8.PlayAirblastSoundEffect(p26) -- name: PlayAirblastSoundEffect
	p26:CreateSound("rbxassetid://17209245422", 1, 1, true, 5)
end
function v_u_8.AirblastEffect(p27) -- name: AirblastEffect
	-- upvalues: (copy) v_u_6, (copy) v_u_3, (copy) v_u_4
	local v28 = {}
	for _, v29 in pairs((v_u_6:FindFirstChild(p27.Name) or v_u_6.Default).Attachment:GetChildren()) do
		local v30 = v29:Clone()
		v30.Parent = p27._muzzle_attachments[1]
		v_u_3:AddItem(v30, 5)
		table.insert(v28, v30)
	end
	v_u_4:PlayParticles(v28)
	p27:PlayAirblastSoundEffect()
end
function v_u_8._CreateFlameSoundEffects(p31) -- name: _CreateFlameSoundEffects
	return { p31:CreateSound("rbxassetid://17209245734", 1.5, 1, true) }
end
function v_u_8._Setup(p32) -- name: _Setup
	-- upvalues: (copy) v_u_7
	for _, v33 in pairs((v_u_7:FindFirstChild(p32.Name) or v_u_7.Default).Attachment:GetChildren()) do
		local v34 = v33:Clone()
		v34.Parent = p32._muzzle_attachments[1]
		local v35 = p32._flame_particles
		table.insert(v35, v34)
	end
end
function v_u_8._Init(p36) -- name: _Init
	p36:_Setup()
end
return v_u_8