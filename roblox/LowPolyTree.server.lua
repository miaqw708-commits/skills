-- LowPolyTree (Script) - Workspace'e düşük poligonlu bir ağaç kurar.
-- Tek script: require ve ModuleScript kullanılmaz.
-- Kurulum: ServerScriptService içine Script olarak koy.

local CONFIG = {
	Position = Vector3.new(0, 0, 0),
	TrunkHeight = 6,
	TrunkRadius = 0.7,
	TierCount = 3,
	TierBaseSize = 10,
	TierHeight = 4,
	TierSpacing = 3.2,
	TrunkColor = Color3.fromRGB(110, 78, 50),
	LeafColor = Color3.fromRGB(70, 140, 60),
	LeafColorTop = Color3.fromRGB(95, 170, 80),
}

local function makePart(name, parent, size, cframe, color)
	local part = Instance.new("Part")
	part.Name = name
	part.Anchored = true
	part.CanCollide = true
	part.Material = Enum.Material.SmoothPlastic
	part.Color = color
	part.TopSurface = Enum.SurfaceType.Smooth
	part.BottomSurface = Enum.SurfaceType.Smooth
	part.Size = size
	part.CFrame = cframe
	part.Parent = parent
	return part
end

local function buildTree(origin)
	local model = Instance.new("Model")
	model.Name = "LowPolyTree"

	-- Gövde: dikey silindir (Cylinder X ekseninde uzanır, 90° döndürüyoruz)
	local trunkCenterY = CONFIG.TrunkHeight / 2
	local trunk = makePart(
		"Trunk",
		model,
		Vector3.new(CONFIG.TrunkHeight, CONFIG.TrunkRadius * 2, CONFIG.TrunkRadius * 2),
		CFrame.new(origin + Vector3.new(0, trunkCenterY, 0)) * CFrame.Angles(0, 0, math.rad(90)),
		CONFIG.TrunkColor
	)
	trunk.Shape = Enum.PartType.Cylinder

	-- Yapraklar: üst üste binen piramit katmanları
	for i = 1, CONFIG.TierCount do
		local scale = 1 - (i - 1) * 0.25
		local size = CONFIG.TierBaseSize * scale
		local baseY = CONFIG.TrunkHeight + (i - 1) * CONFIG.TierSpacing
		local color = if i == CONFIG.TierCount then CONFIG.LeafColorTop else CONFIG.LeafColor

		local tier = makePart(
			"Leaves" .. i,
			model,
			Vector3.new(size, CONFIG.TierHeight, size),
			CFrame.new(origin + Vector3.new(0, baseY + CONFIG.TierHeight / 2, 0)),
			color
		)

		local mesh = Instance.new("SpecialMesh")
		mesh.MeshType = Enum.MeshType.Pyramid
		mesh.Parent = tier
	end

	model.Parent = workspace
	return model
end

buildTree(CONFIG.Position)
