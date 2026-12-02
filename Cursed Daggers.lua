local v1 = game:GetService("Players")
local v_u_2 = require(v1.LocalPlayer.PlayerScripts.Modules.ViewModels.BaseDaggers)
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
function v_u_3.PlayHitmarkerSound(p7, p8, p9, p10) -- name: PlayHitmarkerSound
	-- upvalues: (copy) v_u_2
	v_u_2.PlayHitmarkerSound(p7, p8, p9, p10)
	p7:_CreateHitmarkerSound("rbxassetid://96571931025850", 1.25 / p8, 1 + 0.25 * math.random(), script, true, 1)
	if p9 then
		p7:_CreateHitmarkerSound("rbxassetid://106523082492142", 1 / p8, 1.75 + 0.25 * math.random(), script, true, 1)
	end
end
function v_u_3._Init(p11) -- name: _Init
	p11:_RegisterAmmoVisual(p11.ItemModel:WaitForChild("LeftBody"):WaitForChild("MeshPart1"), 1)
	p11:_RegisterAmmoVisual(p11.ItemModel:WaitForChild("LeftBody"):WaitForChild("MeshPart2"), 1)
	p11:_RegisterAmmoVisual(p11.ItemModel:WaitForChild("LeftBody"):WaitForChild("MeshPart3"), 1)
	p11:_RegisterAmmoVisual(p11.ItemModel:WaitForChild("LeftBody"):WaitForChild("MeshPart4"), 1)
	p11:_RegisterAmmoVisual(p11.ItemModel:WaitForChild("LeftBody"):WaitForChild("MeshPart5"), 1)
	p11:_RegisterAmmoVisual(p11.ItemModel:WaitForChild("RightBody"):WaitForChild("MeshPart1"), 2)
	p11:_RegisterAmmoVisual(p11.ItemModel:WaitForChild("RightBody"):WaitForChild("MeshPart2"), 2)
	p11:_RegisterAmmoVisual(p11.ItemModel:WaitForChild("RightBody"):WaitForChild("MeshPart3"), 2)
	p11:_RegisterAmmoVisual(p11.ItemModel:WaitForChild("RightBody"):WaitForChild("MeshPart4"), 2)
	p11:_RegisterAmmoVisual(p11.ItemModel:WaitForChild("RightBody"):WaitForChild("MeshPart5"), 2)
end
return v_u_3