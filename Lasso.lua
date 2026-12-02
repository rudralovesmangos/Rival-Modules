local v1 = game:GetService("Players")
local v_u_2 = require(v1.LocalPlayer.PlayerScripts.Modules.ViewModels.Grappler)
local v_u_3 = setmetatable({}, v_u_2)
v_u_3.__index = v_u_3
function v_u_3.new(...) -- name: new
	-- upvalues: (copy) v_u_2, (copy) v_u_3
	local v4 = v_u_2.new(...)
	local v5 = v_u_3
	local v6 = setmetatable(v4, v5)
	v6._rope_constraint = v6.ItemModel:WaitForChild("Rope 2"):WaitForChild("Part3"):WaitForChild("Attachment"):WaitForChild("RopeConstraint")
	v6._hook_submodel_hidden_until = 0
	v6:_Init()
	return v6
end
function v_u_3.HideHookSubModel(p7, p8) -- name: HideHookSubModel
	p7:HideSubModel("Rope 2", p8)
	p7._hook_submodel_hidden_until = tick() + p8
	p7:_UpdateRopeEnabled()
	task.delay(p8, p7._UpdateRopeEnabled, p7)
end
function v_u_3.PlayShootSounds(p9) -- name: PlayShootSounds
	p9:CreateSound("rbxassetid://125047201358688", 1.25, 0.9 + 0.2 * math.random(), true, 5)
end
function v_u_3.PlayPullSounds(p10) -- name: PlayPullSounds
	p10:CreateSound("rbxassetid://125047201358688", 1.25, 1.4 + 0.2 * math.random(), true, 5)
end
function v_u_3._UpdateRopeEnabled(p11) -- name: _UpdateRopeEnabled
	local v12 = p11._rope_constraint
	local v13 = tick() > p11._hook_submodel_hidden_until and not p11.Animator:IsAnimationPlaying("Shoot")
	if v13 then
		v13 = not p11.Animator:IsAnimationPlaying("ShootWaiting")
	end
	v12.Visible = v13
end
function v_u_3._Init(p_u_14) -- name: _Init
	p_u_14.AnimationPlayed:Connect(function()
		-- upvalues: (copy) p_u_14
		p_u_14:_UpdateRopeEnabled()
	end)
	p_u_14.AnimationStopped:Connect(function()
		-- upvalues: (copy) p_u_14
		p_u_14:_UpdateRopeEnabled()
	end)
	p_u_14:_UpdateRopeEnabled()
end
return v_u_3