local v1 = game:GetService("ReplicatedStorage")
local v2 = game:GetService("Players")
local v_u_3 = require(v1.Modules.Utility)
local v_u_4 = require(v2.LocalPlayer.PlayerScripts.Modules:WaitForChild("ViewModels"):WaitForChild("Maul"))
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
function v_u_5.SlamSoundEffect(_, p9, _) -- name: SlamSoundEffect
	-- upvalues: (copy) v_u_3
	v_u_3:CreateSound("rbxassetid://72483809453170", 0.75 + 0.25 * math.random(), 0.9 + 0.2 * math.random(), p9, true, 10)
	v_u_3:CreateSound("rbxassetid://129922197154277", 0.75 + 0.25 * math.random(), 0.9 + 0.2 * math.random(), p9, true, 10)
	v_u_3:CreateSound("rbxassetid://122278439418848", 1.25 + 0.125 * math.random(), 0.9 + 0.2 * math.random(), p9, true, 10)
	v_u_3:CreateSound("rbxassetid://118428196202943", 1.25 + 0.125 * math.random(), 0.95 + 0.1 * math.random(), p9, true, 10)
end
function v_u_5._Init(_) -- name: _Init end
return v_u_5