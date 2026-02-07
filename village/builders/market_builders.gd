class_name MarketBuilders
extends BaseBuilder

func get_build_configs() -> Array:
	return [
		{"type": "shop", "count": 8, "zone": VillageZones.MARKET, "builder": build_shop},
		{"type": "tavern", "count": 3, "zone": VillageZones.MARKET, "builder": build_tavern},
		{"type": "bakery", "count": 2, "zone": VillageZones.MARKET, "builder": build_bakery},
		{"type": "market_stall", "count": 6, "zone": VillageZones.MARKET, "builder": build_market_stall},
		{"type": "butcher", "count": 2, "zone": VillageZones.MARKET, "builder": build_butcher},
		{"type": "fishmonger", "count": 2, "zone": VillageZones.WATERFRONT, "builder": build_fishmonger},
		{"type": "herbalist", "count": 2, "zone": VillageZones.MARKET, "builder": build_herbalist},
		{"type": "tailor", "count": 2, "zone": VillageZones.MARKET, "builder": build_tailor},
		{"type": "jeweler", "count": 1, "zone": VillageZones.NOBLE, "builder": build_jeweler},
		{"type": "general_store", "count": 2, "zone": VillageZones.MARKET, "builder": build_general_store},
		{"type": "wine_shop", "count": 2, "zone": VillageZones.MARKET, "builder": build_wine_shop},
		{"type": "cheese_shop", "count": 2, "zone": VillageZones.MARKET, "builder": build_cheese_shop},
		{"type": "spice_stall", "count": 4, "zone": VillageZones.MARKET, "builder": build_spice_stall},
		{"type": "flower_stall", "count": 4, "zone": VillageZones.MARKET, "builder": build_flower_stall},
	]

func _build_shop_base(parent: Node3D, zone: Rect2, awning_color: Color) -> Node3D:
	var pos = _try_place(zone, 4.5, 5.0)
	if pos == null: return null
	var rot := _random_rotation()
	var shop := Node3D.new()
	shop.position = pos
	shop.rotation_degrees.y = rot
	parent.add_child(shop)
	var body := CSGBox3D.new()
	body.size = Vector3(4.5, 3.0, 5.0)
	body.position = Vector3(0, 1.5, 0)
	body.material = _make_mat(VillageColors.WALL_LIGHT)
	body.use_collision = true
	shop.add_child(body)
	var roof := CSGMesh3D.new()
	var rm := PrismMesh.new()
	rm.size = Vector3(5.0, 1.5, 5.5)
	roof.mesh = rm
	roof.position = Vector3(0, 3.75, 0)
	roof.material = _make_mat(VillageColors.ROOF_BROWN)
	shop.add_child(roof)
	var awning := CSGBox3D.new()
	awning.size = Vector3(4.0, 0.1, 1.5)
	awning.position = Vector3(0, 2.5, 3.2)
	awning.material = _make_mat(awning_color)
	shop.add_child(awning)
	for sx in [-1.5, 1.5]:
		var pole := CSGCylinder3D.new()
		pole.radius = 0.05
		pole.height = 1.5
		pole.position = Vector3(sx, 1.8, 3.8)
		pole.material = _make_mat(VillageColors.WOOD)
		shop.add_child(pole)
	var door := CSGBox3D.new()
	door.size = Vector3(1.0, 1.8, 0.1)
	door.position = Vector3(0, 0.9, 2.55)
	door.material = _make_mat(VillageColors.DOOR)
	shop.add_child(door)
	var sign_board := CSGBox3D.new()
	sign_board.size = Vector3(1.5, 0.6, 0.08)
	sign_board.position = Vector3(0, 3.2, 2.55)
	sign_board.material = _make_mat(VillageColors.WOOD)
	shop.add_child(sign_board)
	return shop

func build_shop(parent: Node3D, zone: Rect2) -> void:
	var awning_color: Color = [VillageColors.AWNING, VillageColors.AWNING2][ctx.rng.randi() % 2]
	_build_shop_base(parent, zone, awning_color)

func build_tavern(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 7.0, 6.0)
	if pos == null: return
	var tav := Node3D.new()
	tav.position = pos
	tav.rotation_degrees.y = _random_rotation()
	parent.add_child(tav)
	var floor1 := CSGBox3D.new()
	floor1.size = Vector3(6.0, 3.0, 5.0)
	floor1.position = Vector3(0, 1.5, 0)
	floor1.material = _make_mat(VillageColors.WALL_LIGHT)
	floor1.use_collision = true
	tav.add_child(floor1)
	var floor2 := CSGBox3D.new()
	floor2.size = Vector3(6.5, 2.5, 5.5)
	floor2.position = Vector3(0, 4.25, 0)
	floor2.material = _make_mat(VillageColors.WALL_DARK)
	floor2.use_collision = true
	tav.add_child(floor2)
	var roof := CSGMesh3D.new()
	var rm := PrismMesh.new()
	rm.size = Vector3(7.0, 2.0, 6.0)
	roof.mesh = rm
	roof.position = Vector3(0, 6.5, 0)
	roof.material = _make_mat(VillageColors.ROOF_RED)
	tav.add_child(roof)
	var sign_pole := CSGCylinder3D.new()
	sign_pole.radius = 0.04
	sign_pole.height = 1.5
	sign_pole.position = Vector3(2.0, 3.5, 2.55)
	sign_pole.rotation_degrees.z = 90
	sign_pole.material = _make_mat(VillageColors.IRON)
	tav.add_child(sign_pole)
	var sign_board := CSGBox3D.new()
	sign_board.size = Vector3(0.8, 0.5, 0.06)
	sign_board.position = Vector3(2.6, 3.2, 2.55)
	sign_board.material = _make_mat(VillageColors.WOOD)
	tav.add_child(sign_board)
	var door := CSGBox3D.new()
	door.size = Vector3(1.2, 2.0, 0.1)
	door.position = Vector3(0, 1.0, 2.55)
	door.material = _make_mat(VillageColors.DOOR)
	tav.add_child(door)

func build_bakery(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 5.5, 5.0)
	if pos == null: return
	var bk := Node3D.new()
	bk.position = pos
	bk.rotation_degrees.y = _random_rotation()
	parent.add_child(bk)
	var body := CSGBox3D.new()
	body.size = Vector3(4.5, 3.0, 4.0)
	body.position = Vector3(0, 1.5, 0)
	body.material = _make_mat(VillageColors.BAKERY)
	body.use_collision = true
	bk.add_child(body)
	var roof := CSGMesh3D.new()
	var rm := PrismMesh.new()
	rm.size = Vector3(5.0, 1.5, 4.5)
	roof.mesh = rm
	roof.position = Vector3(0, 3.75, 0)
	roof.material = _make_mat(VillageColors.ROOF_RED)
	bk.add_child(roof)
	var oven := CSGCylinder3D.new()
	oven.radius = 1.0
	oven.height = 1.5
	oven.sides = 10
	oven.position = Vector3(-2.8, 0.75, 0)
	oven.rotation_degrees.z = 90
	oven.material = _make_mat(VillageColors.STONE)
	bk.add_child(oven)
	var chimney := CSGCylinder3D.new()
	chimney.radius = 0.2
	chimney.height = 2.5
	chimney.sides = 8
	chimney.position = Vector3(-2.8, 2.5, 0)
	chimney.material = _make_mat(VillageColors.STONE_DARK)
	bk.add_child(chimney)
	var door := CSGBox3D.new()
	door.size = Vector3(1.0, 1.8, 0.1)
	door.position = Vector3(0, 0.9, 2.05)
	door.material = _make_mat(VillageColors.DOOR)
	bk.add_child(door)

func build_market_stall(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 4.0, 3.0)
	if pos == null: return
	var cloth_colors := VillageColors.STALL_CLOTHS
	var stall := Node3D.new()
	stall.position = pos
	stall.rotation_degrees.y = _random_rotation()
	parent.add_child(stall)
	for x in [-1.5, 1.5]:
		for z in [-1.0, 1.0]:
			var pole := CSGCylinder3D.new()
			pole.radius = 0.06
			pole.height = 2.5
			pole.position = Vector3(x, 1.25, z)
			pole.material = _make_mat(VillageColors.WOOD)
			stall.add_child(pole)
	var canopy := CSGBox3D.new()
	canopy.size = Vector3(3.5, 0.08, 2.5)
	canopy.position = Vector3(0, 2.5, 0)
	canopy.material = _make_mat(cloth_colors[ctx.rng.randi() % cloth_colors.size()])
	stall.add_child(canopy)
	var counter := CSGBox3D.new()
	counter.size = Vector3(3.0, 0.8, 0.4)
	counter.position = Vector3(0, 0.9, 1.0)
	counter.material = _make_mat(VillageColors.WOOD)
	stall.add_child(counter)
	for i in range(3):
		var good := CSGBox3D.new()
		good.size = Vector3(0.4, 0.3, 0.3)
		good.position = Vector3(-0.8 + i * 0.8, 1.45, 1.0)
		good.material = _make_mat(VillageColors.WALL_COLORS[i % VillageColors.WALL_COLORS.size()])
		stall.add_child(good)

func build_butcher(parent: Node3D, zone: Rect2) -> void:
	var s := _build_shop_base(parent, zone, VillageColors.CLOTH_RED)
	if s == null: return
	# Hanging hooks
	for i in range(2):
		var hook := CSGCylinder3D.new()
		hook.radius = 0.02
		hook.height = 0.5
		hook.sides = 4
		hook.position = Vector3(-0.5 + i * 1.0, 2.3, 3.0)
		hook.material = _make_mat(VillageColors.IRON)
		s.add_child(hook)

func build_fishmonger(parent: Node3D, zone: Rect2) -> void:
	_build_shop_base(parent, zone, VillageColors.CLOTH_BLUE)

func build_herbalist(parent: Node3D, zone: Rect2) -> void:
	var s := _build_shop_base(parent, zone, VillageColors.STALL_CLOTH3)
	if s == null: return
	# Hanging herbs
	for i in range(3):
		var herb := CSGBox3D.new()
		herb.size = Vector3(0.2, 0.4, 0.2)
		herb.position = Vector3(-0.6 + i * 0.6, 2.3, 3.0)
		herb.material = _make_mat(VillageColors.TREE_LEAVES)
		s.add_child(herb)

func build_tailor(parent: Node3D, zone: Rect2) -> void:
	_build_shop_base(parent, zone, VillageColors.PURPLE)

func build_jeweler(parent: Node3D, zone: Rect2) -> void:
	_build_shop_base(parent, zone, VillageColors.GOLD)

func build_general_store(parent: Node3D, zone: Rect2) -> void:
	_build_shop_base(parent, zone, VillageColors.AWNING)

func build_wine_shop(parent: Node3D, zone: Rect2) -> void:
	var s := _build_shop_base(parent, zone, VillageColors.PURPLE)
	if s == null: return
	# Barrel outside
	var barrel := CSGCylinder3D.new()
	barrel.radius = 0.4
	barrel.height = 0.8
	barrel.sides = 8
	barrel.position = Vector3(2.0, 0.4, 2.5)
	barrel.material = _make_mat(VillageColors.WOOD)
	s.add_child(barrel)

func build_cheese_shop(parent: Node3D, zone: Rect2) -> void:
	_build_shop_base(parent, zone, VillageColors.HAY)

func build_spice_stall(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 3.5, 2.5)
	if pos == null: return
	var stall := Node3D.new()
	stall.position = pos
	stall.rotation_degrees.y = _random_rotation()
	parent.add_child(stall)
	for x in [-1.2, 1.2]:
		for z in [-0.8, 0.8]:
			var pole := CSGCylinder3D.new()
			pole.radius = 0.05
			pole.height = 2.2
			pole.position = Vector3(x, 1.1, z)
			pole.material = _make_mat(VillageColors.WOOD)
			stall.add_child(pole)
	var canopy := CSGBox3D.new()
	canopy.size = Vector3(3.0, 0.06, 2.0)
	canopy.position = Vector3(0, 2.2, 0)
	canopy.material = _make_mat(VillageColors.STALL_CLOTH)
	stall.add_child(canopy)
	var counter := CSGBox3D.new()
	counter.size = Vector3(2.5, 0.7, 0.35)
	counter.position = Vector3(0, 0.8, 0.8)
	counter.material = _make_mat(VillageColors.WOOD)
	stall.add_child(counter)
	# Spice bowls
	for i in range(4):
		var bowl := CSGCylinder3D.new()
		bowl.radius = 0.15
		bowl.height = 0.1
		bowl.sides = 8
		bowl.position = Vector3(-0.6 + i * 0.4, 1.2, 0.8)
		bowl.material = _make_mat([VillageColors.HAY, VillageColors.ROOF_RED, VillageColors.CLAY, VillageColors.MOSS][i])
		stall.add_child(bowl)

func build_flower_stall(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 3.5, 2.5)
	if pos == null: return
	var stall := Node3D.new()
	stall.position = pos
	stall.rotation_degrees.y = _random_rotation()
	parent.add_child(stall)
	for x in [-1.2, 1.2]:
		for z in [-0.8, 0.8]:
			var pole := CSGCylinder3D.new()
			pole.radius = 0.05
			pole.height = 2.2
			pole.position = Vector3(x, 1.1, z)
			pole.material = _make_mat(VillageColors.WOOD)
			stall.add_child(pole)
	var canopy := CSGBox3D.new()
	canopy.size = Vector3(3.0, 0.06, 2.0)
	canopy.position = Vector3(0, 2.2, 0)
	canopy.material = _make_mat(VillageColors.STALL_CLOTH3)
	stall.add_child(canopy)
	# Flower pots
	for i in range(4):
		var pot := CSGCylinder3D.new()
		pot.radius = 0.2
		pot.height = 0.3
		pot.sides = 8
		pot.position = Vector3(-0.6 + i * 0.4, 0.15, 0.5)
		pot.material = _make_mat(VillageColors.CLAY)
		stall.add_child(pot)
		var flower := CSGCylinder3D.new()
		flower.radius = 0.15
		flower.height = 0.2
		flower.sides = 6
		flower.position = Vector3(-0.6 + i * 0.4, 0.4, 0.5)
		flower.material = _make_mat([VillageColors.CLOTH_RED, VillageColors.YELLOW_LIGHT, VillageColors.PURPLE, VillageColors.AWNING2][i])
		stall.add_child(flower)
