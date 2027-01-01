-- LowPolyTree (Script) - Workspace'e düşük poligonlu, katmanlı ve facetli bir ağaç kurar.
-- Tek script: require ve ModuleScript yok. Seed sabit olduğu için her çalıştırmada aynı ağaç çıkar.
-- Kurulum: ServerScriptService içine Script olarak koy.

local CONFIG = {
	Position = Vector3.new(0, 0, 0),
	Seed = 7,
	TrunkHeight = 9,
	TrunkRadius = 0.9,
	TierCount = 4,
	TierBaseSize = 12,
	TierHeight = 5,
	TierSpacing = 3.6,
	ShardsPerTier = 5,
	BarkColors = { Color3.fromRGB(96, 66, 42), Color3.fromRGB(118, 82, 52) },
	LeafColors = {
		Color3.fromRGB(46, 108, 50),
		Color3.fromRGB(66, 134, 58),
		Color3.fromRGB(92, 162, 76),
		Color3.fromRGB(118, 184, 92),
	},
}

local rng = Random.new(CONFIG.Seed)

local function pick(list)
	return list[rng:NextInteger(1, #list)]
end

local function makePart(name, parent, size, cframe, color, material)
	local part = Instance.new("Part")
	part.Name = name
	part.Anchored = true
	part.CanCollide = true
	part.Material = material or Enum.Material.SmoothPlastic
	part.Color = color
	part.TopSurface = Enum.SurfaceType.Smooth
	part.BottomSurface = Enum.SurfaceType.Smooth
	part.Size = size
	part.CFrame = cframe
	part.Parent = parent
	return part
end

local function makePyramid(name, parent, size, cframe, color)
	local part = makePart(name, parent, size, cframe, color)
	local mesh = Instance.new("SpecialMesh")
	mesh.MeshType = Enum.MeshType.Pyramid
	mesh.Parent = part
	return part
end

local function buildTrunk(model, origin)
	-- 3 dilim: yukarı doğru incelen, her dilimi hafif kaydırılmış gövde
	local segments = 3
	local segHeight = CONFIG.TrunkHeight / segments
	local y = 0
	for i = 1, segments do
		local radius = CONFIG.TrunkRadius * (1 - (i - 1) * 0.15)
		local lean = Vector3.new(rng:NextNumber(-0.3, 0.3), 0, rng:NextNumber(-0.3, 0.3))
		local center = origin + Vector3.new(0, y + segHeight / 2, 0) + lean
		local yaw = rng:NextNumber(0, math.pi * 2)
		local part = makePart(
			"Trunk" .. i,
			model,
			Vector3.new(segHeight, radius * 2, radius * 2),
			CFrame.new(center) * CFrame.Angles(0, yaw, math.rad(90)),
			pick(CONFIG.BarkColors),
			Enum.Material.Wood
		)
		part.Shape = Enum.PartType.Cylinder
		y += segHeight
	end
end

local function buildFoliage(model, origin)
	local firstTierY = CONFIG.TrunkHeight - 1

	for t = 1, CONFIG.TierCount do
		local scale = 1 - (t - 1) * 0.22
		local tierSize = CONFIG.TierBaseSize * scale
		local tierY = firstTierY + (t - 1) * CONFIG.TierSpacing

		-- Her katman, farklı açılı piramit parçalarından oluşur: facetli görünüm
		for s = 1, CONFIG.ShardsPerTier do
			local yaw = (s / CONFIG.ShardsPerTier) * math.pi * 2 + rng:NextNumber(-0.25, 0.25)
			local spread = tierSize * 0.18
			local offset = Vector3.new(math.cos(yaw) * spread, 0, math.sin(yaw) * spread)
			local size = tierSize * rng:NextNumber(0.85, 1.05)
			local center = origin + Vector3.new(0, tierY + CONFIG.TierHeight / 2, 0) + offset
			local tilt = CFrame.Angles(math.rad(rng:NextNumber(-12, 12)), yaw, math.rad(rng:NextNumber(-12, 12)))

			makePyramid(
				"Leaves" .. t .. "_" .. s,
				model,
				Vector3.new(size, CONFIG.TierHeight, size),
				CFrame.new(center) * tilt,
				pick(CONFIG.LeafColors)
			)
		end
	end

	-- Tepe: en üstteki sivri uç
	local topTierTop = firstTierY + (CONFIG.TierCount - 1) * CONFIG.TierSpacing + CONFIG.TierHeight
	local spikeHeight = 6
	makePyramid(
		"Spike",
		model,
		Vector3.new(CONFIG.TierBaseSize * 0.35, spikeHeight, CONFIG.TierBaseSize * 0.35),
		CFrame.new(origin + Vector3.new(0, topTierTop + spikeHeight / 2, 0)),
		CONFIG.LeafColors[#CONFIG.LeafColors]
	)
end

local function buildTree(origin)
	local model = Instance.new("Model")
	model.Name = "LowPolyTree"

	buildTrunk(model, origin)
	buildFoliage(model, origin)

	model.Parent = workspace
	return model
end

buildTree(CONFIG.Position)
