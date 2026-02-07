class_name CraftBuilders
extends BaseBuilder

func get_build_configs() -> Array:
	return [
		{"type": "blacksmith", "count": 2, "zone": VillageZones.MARKET, "builder": build_blacksmith},
		{"type": "tannery", "count": 2, "zone": VillageZones.FARM, "builder": build_tannery},
		{"type": "potter", "count": 2, "zone": VillageZones.MARKET, "builder": build_potter},
		{"type": "weaver", "count": 2, "zone": VillageZones.MARKET, "builder": build_weaver},
		{"type": "carpenter", "count": 2, "zone": VillageZones.FARM, "builder": build_carpenter},
		{"type": "mason", "count": 1, "zone": VillageZones.DEFENSE, "builder": build_mason},
		{"type": "glassblower", "count": 1, "zone": VillageZones.MARKET, "builder": build_glassblower},
		{"type": "chandler", "count": 1, "zone": VillageZones.MARKET, "builder": build_chandler},
		{"type": "dyer", "count": 1, "zone": VillageZones.WATERFRONT, "builder": build_dyer},
		{"type": "rope_maker", "count": 1, "zone": VillageZones.WATERFRONT, "builder": build_rope_maker},
		{"type": "cooper", "count": 1, "zone": VillageZones.FARM, "builder": build_cooper},
		{"type": "sawmill", "count": 1, "zone": VillageZones.FARM, "builder": build_sawmill},
	]

func _build_workshop(parent: Node3D, zone: Rect2, w: float, d: float, wall_c: Color, roof_c: Color) -> Node3D:
	var pos = _try_place(zone, w + 1.0, d + 1.0)
	if pos == null: return null
	return _build_simple_building(parent, pos, _random_rotation(), w, 3.0, d, wall_c, roof_c)

func build_blacksmith(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 6.0, 5.0)
	if pos == null: return
	var bs := Node3D.new()
	bs.position = pos
	bs.rotation_degrees.y = _random_rotation()
	parent.add_child(bs)
	var body := CSGBox3D.new()
	body.size = Vector3(5.0, 3.0, 4.5)
	body.position = Vector3(0, 1.5, 0)
	body.material = _make_mat(VillageColors.WALL_DARK)
	body.use_collision = true
	bs.add_child(body)
	var roof := CSGMesh3D.new()
	var rm := PrismMesh.new()
	rm.size = Vector3(5.5, 1.5, 5.0)
	roof.mesh = rm
	roof.position = Vector3(0, 3.75, 0)
	roof.material = _make_mat(VillageColors.ROOF_DARK)
	bs.add_child(roof)
	var chimney := CSGBox3D.new()
	chimney.size = Vector3(0.8, 4.0, 0.8)
	chimney.position = Vector3(-1.8, 3.5, -1.5)
	chimney.material = _make_mat(VillageColors.STONE_DARK)
	bs.add_child(chimney)
	var pedestal := CSGCylinder3D.new()
	pedestal.radius = 0.3
	pedestal.height = 0.6
	pedestal.sides = 8
	pedestal.position = Vector3(1.5, 0.3, 2.8)
	pedestal.material = _make_mat(VillageColors.STONE)
	bs.add_child(pedestal)
	var anvil := CSGBox3D.new()
	anvil.size = Vector3(0.6, 0.25, 0.35)
	anvil.position = Vector3(1.5, 0.72, 2.8)
	anvil.material = _make_mat(VillageColors.IRON)
	bs.add_child(anvil)
	var door := CSGBox3D.new()
	door.size = Vector3(1.0, 1.8, 0.1)
	door.position = Vector3(0, 0.9, 2.3)
	door.material = _make_mat(VillageColors.DOOR)
	bs.add_child(door)

func build_tannery(parent: Node3D, zone: Rect2) -> void:
	var bld := _build_workshop(parent, zone, 5.0, 4.0, VillageColors.WALL_DARK, VillageColors.ROOF_BROWN)
	if bld == null: return
	# Drying rack
	var rack := CSGBox3D.new()
	rack.size = Vector3(2.0, 1.5, 0.1)
	rack.position = Vector3(3.0, 0.75, 0)
	rack.material = _make_mat(VillageColors.WOOD)
	bld.add_child(rack)
	# Leather pieces
	var leather := CSGBox3D.new()
	leather.size = Vector3(0.8, 0.6, 0.05)
	leather.position = Vector3(3.0, 1.0, 0.08)
	leather.material = _make_mat(VillageColors.LEATHER)
	bld.add_child(leather)

func build_potter(parent: Node3D, zone: Rect2) -> void:
	var bld := _build_workshop(parent, zone, 4.0, 3.5, VillageColors.CLAY, VillageColors.ROOF_RED)
	if bld == null: return
	# Pots outside
	for i in range(3):
		var pot := CSGCylinder3D.new()
		pot.radius = 0.25
		pot.height = 0.4
		pot.sides = 8
		pot.position = Vector3(-0.6 + i * 0.6, 0.2, 2.2)
		pot.material = _make_mat(VillageColors.CLAY)
		bld.add_child(pot)

func build_weaver(parent: Node3D, zone: Rect2) -> void:
	var bld := _build_workshop(parent, zone, 4.5, 4.0, VillageColors.WALL_LIGHT, VillageColors.ROOF_BROWN)
	if bld == null: return
	# Cloth display
	var cloth := CSGBox3D.new()
	cloth.size = Vector3(1.5, 1.0, 0.05)
	cloth.position = Vector3(0, 1.5, 2.3)
	cloth.material = _make_mat(VillageColors.CLOTH_BLUE)
	bld.add_child(cloth)

func build_carpenter(parent: Node3D, zone: Rect2) -> void:
	var bld := _build_workshop(parent, zone, 5.0, 4.5, VillageColors.WOOD, VillageColors.ROOF_DARK)
	if bld == null: return
	# Lumber pile
	var lumber := CSGBox3D.new()
	lumber.size = Vector3(2.0, 0.6, 1.0)
	lumber.position = Vector3(3.0, 0.3, 0)
	lumber.material = _make_mat(VillageColors.WOOD)
	bld.add_child(lumber)

func build_mason(parent: Node3D, zone: Rect2) -> void:
	var bld := _build_workshop(parent, zone, 5.0, 4.0, VillageColors.STONE, VillageColors.ROOF_DARK)
	if bld == null: return
	# Stone blocks
	for i in range(3):
		var block := CSGBox3D.new()
		block.size = Vector3(0.6, 0.4, 0.6)
		block.position = Vector3(-0.8 + i * 0.8, 0.2, 2.5)
		block.material = _make_mat(VillageColors.STONE)
		bld.add_child(block)

func build_glassblower(parent: Node3D, zone: Rect2) -> void:
	var bld := _build_workshop(parent, zone, 4.0, 3.5, VillageColors.WALL_DARK, VillageColors.ROOF_RED)
	if bld == null: return
	var chimney := CSGCylinder3D.new()
	chimney.radius = 0.3
	chimney.height = 2.5
	chimney.sides = 8
	chimney.position = Vector3(-1.5, 3.0, 0)
	chimney.material = _make_mat(VillageColors.STONE_DARK)
	bld.add_child(chimney)

func build_chandler(parent: Node3D, zone: Rect2) -> void:
	_build_workshop(parent, zone, 4.0, 3.5, VillageColors.BAKERY, VillageColors.ROOF_BROWN)

func build_dyer(parent: Node3D, zone: Rect2) -> void:
	var bld := _build_workshop(parent, zone, 4.5, 4.0, VillageColors.WALL_LIGHT, VillageColors.ROOF_BROWN)
	if bld == null: return
	# Dye vats
	for i in range(2):
		var vat := CSGCylinder3D.new()
		vat.radius = 0.5
		vat.height = 0.6
		vat.sides = 8
		vat.position = Vector3(-0.7 + i * 1.4, 0.3, 2.5)
		vat.material = _make_mat([VillageColors.CLOTH_BLUE, VillageColors.CLOTH_RED][i])
		bld.add_child(vat)

func build_rope_maker(parent: Node3D, zone: Rect2) -> void:
	var bld := _build_workshop(parent, zone, 4.0, 3.5, VillageColors.WOOD, VillageColors.THATCH)
	if bld == null: return
	# Rope coils
	for i in range(2):
		var coil := CSGCylinder3D.new()
		coil.radius = 0.3
		coil.height = 0.4
		coil.sides = 10
		coil.position = Vector3(-0.5 + i * 1.0, 0.2, 2.2)
		coil.material = _make_mat(VillageColors.HAY)
		bld.add_child(coil)

func build_cooper(parent: Node3D, zone: Rect2) -> void:
	var bld := _build_workshop(parent, zone, 4.5, 4.0, VillageColors.WOOD, VillageColors.ROOF_BROWN)
	if bld == null: return
	# Barrels
	for i in range(3):
		var barrel := CSGCylinder3D.new()
		barrel.radius = 0.35
		barrel.height = 0.7
		barrel.sides = 8
		barrel.position = Vector3(-0.8 + i * 0.8, 0.35, 2.5)
		barrel.material = _make_mat(VillageColors.WOOD)
		bld.add_child(barrel)

func build_sawmill(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 8.0, 6.0)
	if pos == null: return
	var sm := Node3D.new()
	sm.position = pos
	sm.rotation_degrees.y = _random_rotation()
	parent.add_child(sm)
	var body := CSGBox3D.new()
	body.size = Vector3(7.0, 3.5, 5.0)
	body.position = Vector3(0, 1.75, 0)
	body.material = _make_mat(VillageColors.WOOD)
	body.use_collision = true
	sm.add_child(body)
	var roof := CSGMesh3D.new()
	var rm := PrismMesh.new()
	rm.size = Vector3(7.5, 2.0, 5.5)
	roof.mesh = rm
	roof.position = Vector3(0, 4.5, 0)
	roof.material = _make_mat(VillageColors.ROOF_DARK)
	sm.add_child(roof)
	# Log pile
	var logs := CSGBox3D.new()
	logs.size = Vector3(3.0, 1.0, 1.5)
	logs.position = Vector3(4.0, 0.5, 0)
	logs.material = _make_mat(VillageColors.WOOD)
	sm.add_child(logs)
	var door := CSGBox3D.new()
	door.size = Vector3(1.5, 2.2, 0.1)
	door.position = Vector3(0, 1.1, 2.55)
	door.material = _make_mat(VillageColors.DOOR)
	sm.add_child(door)
