local v1 = game:GetService("ReplicatedStorage")
local v2 = game:GetService("Players")
local v_u_3 = require(v1.Modules.Utility)
local v_u_4 = require(v2.LocalPlayer.PlayerScripts.Modules:WaitForChild("ClientReplicatedClasses"):WaitForChild("ClientFighter"):WaitForChild("ClientItem"):WaitForChild("ClientViewModel"))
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
function v_u_5.PlayHolodomeSounds(_, p9) -- name: PlayHolodomeSounds
	-- upvalues: (copy) v_u_3
	v_u_3:CreateSound("rbxassetid://89346306548387", 0.375 + 0.25 * math.random(), 1 + 0.25 * math.random(), p9, true, 10)
	v_u_3:CreateSound("rbxassetid://110186001138602", 0.375 + 0.25 * math.random(), 1 + 0.25 * math.random(), p9, true, 10)
end
function v_u_5._Init(_) -- name: _Init end
return v_u_5