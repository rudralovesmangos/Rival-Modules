local v_u_1 = game:GetService("RunService")
local v2 = game:GetService("Players")
local v_u_3 = require(v2.LocalPlayer.PlayerScripts.Modules:WaitForChild("ViewModels"):WaitForChild("Maul"))
local v_u_4 = setmetatable({}, v_u_3)
v_u_4.__index = v_u_4
function v_u_4.new(...) -- name: new
	-- upvalues: (copy) v_u_3, (copy) v_u_4
	local v5 = v_u_3.new(...)
	local v6 = v_u_4
	local v7 = setmetatable(v5, v6)
	v7._eyelids = {}
	v7:_Init()
	return v7
end
function v_u_4._SetupEyelids(p_u_8) -- name: _SetupEyelids
	-- upvalues: (copy) v_u_1
	local v9 = p_u_8.ItemModel:WaitForChild("Body"):WaitForChild("Eyelids")
	local v_u_10 = {}
	local function v14(p11) -- name: eyelid_added
		-- upvalues: (copy) v_u_10, (copy) p_u_8
		local v12 = v_u_10
		local v13 = {
			["Object"] = p11,
			["NextBlink"] = tick() + (0.5 + 3.5 * math.random())
		}
		table.insert(v12, v13)
		p_u_8:_LocalTransparencyModifier(p11, "Blink", 1)
	end
	v9.ChildAdded:Connect(v14)
	for _, v15 in pairs(v9:GetChildren()) do
		v14(v15)
	end
	while not p_u_8._destroyed do
		for _, v16 in pairs(v_u_10) do
			if tick() < v16.NextBlink then
				continue
			end
			v16.NextBlink = tick() + (0.5 + 3.5 * math.random())
			p_u_8:_LocalTransparencyModifier(v16.Object, "Blink", 0)
			task.delay(0.1, p_u_8._LocalTransparencyModifier, p_u_8, v16.Object, "Blink", 1)
		end
		v_u_1.RenderStepped:Wait()
	end
end
function v_u_4._Init(p17) -- name: _Init
	task.spawn(p17._SetupEyelids, p17)
end
return v_u_4