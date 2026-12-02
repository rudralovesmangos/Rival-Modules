local v1 = game:GetService("ReplicatedStorage")
local v2 = game:GetService("Players")
local v_u_3 = require(v1.Modules.BetterDebris)
local v_u_4 = require(v1.Modules.Utility)
local v_u_5 = require(v2.LocalPlayer.PlayerScripts.Modules.ViewModels.BaseRPG)
local v_u_6 = setmetatable({}, v_u_5)
v_u_6.__index = v_u_6
function v_u_6.new(...) -- name: new
	-- upvalues: (copy) v_u_5, (copy) v_u_6
	local v7 = v_u_5.new(...)
	local v8 = v_u_6
	local v9 = setmetatable(v7, v8)
	v9:_Init()
	return v9
end
function v_u_6.ExplosionEffect(_, p10, p11) -- name: ExplosionEffect
	-- upvalues: (copy) v_u_3, (copy) v_u_4
	local v12 = Instance.new("Explosion")
	v12.BlastRadius = p11
	v12.BlastPressure = 0
	v12.ExplosionType = Enum.ExplosionType.NoCraters
	v12.Position = p10
	v12.Parent = workspace
	v_u_3:AddItem(v12, 5)
	v_u_4:CreateSound("rbxasset://sounds/collide.wav", 0.5, 0.9 + 0.2 * math.random(), p10, true, 10)
end
function v_u_6._Init(p_u_13) -- name: _Init
	-- upvalues: (copy) v_u_4
	task.defer(function()
		-- upvalues: (copy) p_u_13, (ref) v_u_4
		p_u_13.ClientItem.ProjectileShot:Connect(function(_, p14)
			-- upvalues: (ref) v_u_4
			local v15 = v_u_4:CreateSound("rbxasset://sounds/Rocket whoosh 01.wav", 0.5, 1, p14.Part, true)
			p14:GetAttributeChangedSignal("Destroying"):Wait()
			v15:Destroy()
		end)
	end)
	p_u_13:_RegisterAmmoVisual(p_u_13.ItemModel:WaitForChild("Rocket"):WaitForChild("Part"))
end
return v_u_6