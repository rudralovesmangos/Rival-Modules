local v1 = game:GetService("Players")
local v_u_2 = require(v1.LocalPlayer.PlayerScripts.Modules.ViewModels["Battle Axe"])
local v_u_3 = setmetatable({}, v_u_2)
v_u_3.__index = v_u_3
function v_u_3.new(...) -- name: new
	-- upvalues: (copy) v_u_2, (copy) v_u_3
	local v4 = v_u_2.new(...)
	local v5 = v_u_3
	local v6 = setmetatable(v4, v5)
	v6:_Init()
	return v6
end
function v_u_3._Setup(p7) -- name: _Setup
	local v8 = math.random(1, 3)
	for v9 = 1, 3 do
		if v9 == v8 then
			continue
		end
		local v10 = p7.ItemModel.Body["Sign" .. v9]
		task.defer(v10.Destroy, v10)
	end
end
function v_u_3._Init(p11) -- name: _Init
	p11:_Setup()
end
return v_u_3