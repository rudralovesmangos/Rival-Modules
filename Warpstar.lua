local v1 = game:GetService("ReplicatedStorage")
local v2 = game:GetService("Players")
local v_u_3 = require(v1.Modules.Utility)
local v_u_4 = require(v2.LocalPlayer.PlayerScripts.Modules.ViewModels.BaseWarpstone)
local v_u_5 = setmetatable({}, v_u_4)
v_u_5.__index = v_u_5
function v_u_5.new(...) -- name: new
	-- upvalues: (copy) v_u_4, (copy) v_u_5
	local v6 = v_u_4.new(...)
	local v7 = v_u_5
	local v8 = setmetatable(v6, v7)
	v8:_Init()
	return v8
end
function v_u_5._Init(p_u_9) -- name: _Init
	-- upvalues: (copy) v_u_3
	task.defer(function()
		-- upvalues: (copy) p_u_9, (ref) v_u_3
		p_u_9.ClientItem.ProjectileThrown:Connect(function(p10, _)
			-- upvalues: (ref) p_u_9, (ref) v_u_3
			p_u_9:_PlayWarpstoneSounds(v_u_3:CreateSound("rbxassetid://115283360430297", 0.25, 1.75 + 0.125 * math.random(), p10, true), v_u_3:CreateSound("rbxassetid://115283360430297", 0.15, 2 + 0.25 * math.random(), p10, true), v_u_3:CreateSound("rbxassetid://90646227087577", 1, 1 + 0.25 * math.random(), p10, true))
		end)
	end)
end
return v_u_5