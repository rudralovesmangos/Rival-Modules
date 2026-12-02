local v1 = game:GetService("Players")
local v_u_2 = require(v1.LocalPlayer.PlayerScripts.Modules.ViewModels.BaseSpear)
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
	for v8 = 1, (1 / 0) do
		local v9 = p7.ItemModel:WaitForChild("Body"):FindFirstChild("MeshPart" .. v8)
		if not v9 then
			break
		end
		p7:_RegisterAmmoVisual(v9, 1)
	end
end
function v_u_3._Init(p10) -- name: _Init
	p10:_Setup()
end
return v_u_3