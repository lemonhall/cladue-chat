class_name ResidentialBuilders
extends BaseBuilder

func get_build_configs() -> Array:
	return [
		{"type": "house", "count": 20, "zone": VillageZones.RESIDENTIAL_W, "builder": build_house},
		{"type": "house", "count": 20, "zone": VillageZones.RESIDENTIAL_E, "builder": build_house},
		{"type": "large_house", "count": 8, "zone": VillageZones.RESIDENTIAL_W, "builder": build_large_house},
		{"type": "large_house", "count": 7, "zone": VillageZones.RESIDENTIAL_E, "builder": build_large_house},
		{"type": "cottage", "count": 10, "zone": VillageZones.RESIDENTIAL_W, "builder": build_cottage},
		{"type": "cottage", "count": 10, "zone": VillageZones.RESIDENTIAL_E, "builder": build_cottage},
		{"type": "townhouse", "count": 6, "zone": VillageZones.RESIDENTIAL_W, "builder": build_townhouse},
		{"type": "townhouse", "count": 6, "zone": VillageZones.RESIDENTIAL_E, "builder": build_townhouse},
		{"type": "thatched_hut", "count": 5, "zone": VillageZones.FARM, "builder": build_thatched_hut},
		{"type": "row_house", "count": 4, "zone": VillageZones.RESIDENTIAL_W, "builder": build_row_house},
		{"type": "row_house", "count": 4, "zone": VillageZones.RESIDENTIAL_E, "builder": build_row_house},
		{"type": "stone_cottage", "count": 4, "zone": VillageZones.RESIDENTIAL_W, "builder": build_stone_cottage},
		{"type": "stone_cottage", "count": 4, "zone": VillageZones.RESIDENTIAL_E, "builder": build_stone_cottage},
		{"type": "attic_house", "count": 3, "zone": VillageZones.RESIDENTIAL_W, "builder": build_attic_house},
		{"type": "attic_house", "count": 3, "zone": VillageZones.RESIDENTIAL_E, "builder": build_attic_house},
		{"type": "balcony_house", "count": 3, "zone": VillageZones.RESIDENTIAL_W, "builder": build_balcony_house},
		{"type": "balcony_house", "count": 3, "zone": VillageZones.RESIDENTIAL_E, "builder": build_balcony_house},
		{"type": "corner_house", "count": 2, "zone": VillageZones.RESIDENTIAL_W, "builder": build_corner_house},
		{"type": "corner_house", "count": 2, "zone": VillageZones.RESIDENTIAL_E, "builder": build_corner_house},
		{"type": "plaster_house", "count": 4, "zone": VillageZones.RESIDENTIAL_W, "builder": build_plaster_house},
		{"type": "plaster_house", "count": 4, "zone": VillageZones.RESIDENTIAL_E, "builder": build_plaster_house},
		{"type": "dormitory", "count": 2, "zone": VillageZones.CIVIC, "builder": build_dormitory},
		{"type": "hovel", "count": 3, "zone": VillageZones.FARM, "builder": build_hovel},
		{"type": "woodcutter_cabin", "count": 3, "zone": VillageZones.FARM, "builder": build_woodcutter_cabin},
	]

func build_house(parent: Node3D, zone: Rect2) -> void:
	var w := ctx.rng.randf_range(3.0, 4.5)
	var d := ctx.rng.randf_range(3.5, 5.0)
	var pos = _try_place(zone, w, d)
	if pos == null: return
	var h := ctx.rng.randf_range(2.5, 3.5)
	var wc: Color = VillageColors.WALL_COLORS[ctx.rng.randi() % VillageColors.WALL_COLORS.size()]
	var rc: Color = VillageColors.ROOF_COLORS[ctx.rng.randi() % VillageColors.ROOF_COLORS.size()]
	_build_simple_building(parent, pos, _random_rotation(), w, h, d, wc, rc)

func build_large_house(parent: Node3D, zone: Rect2) -> void:
	var w := ctx.rng.randf_range(5.0, 6.5)
	var d := ctx.rng.randf_range(5.5, 7.0)
	var pos = _try_place(zone, w, d)
	if pos == null: return
	var h := ctx.rng.randf_range(3.5, 4.5)
	var rot := _random_rotation()
	var bld := _build_simple_building(parent, pos, rot, w, h, d, VillageColors.WALL_WHITE, VillageColors.ROOF_BROWN)
	var chimney := CSGBox3D.new()
	chimney.size = Vector3(0.6, 1.5, 0.6)
	chimney.position = Vector3(w * 0.3, h + 1.0, 0)
	chimney.material = _make_mat(VillageColors.STONE_DARK)
	bld.add_child(chimney)

func build_cottage(parent: Node3D, zone: Rect2) -> void:
	var w := ctx.rng.randf_range(3.0, 4.0)
	var d := ctx.rng.randf_range(3.0, 4.0)
	var pos = _try_place(zone, w, d)
	if pos == null: return
	var h := ctx.rng.randf_range(2.2, 2.8)
	var bld := _build_simple_building(parent, pos, _random_rotation(), w, h, d, VillageColors.WALL_LIGHT, VillageColors.THATCH)
	var planter := CSGBox3D.new()
	planter.size = Vector3(w * 0.6, 0.3, 0.3)
	planter.position = Vector3(0, 0.15, d / 2.0 + 0.2)
	planter.material = _make_mat(VillageColors.WOOD)
	bld.add_child(planter)

func build_townhouse(parent: Node3D, zone: Rect2) -> void:
	var w := ctx.rng.randf_range(3.5, 4.5)
	var d := ctx.rng.randf_range(4.0, 5.5)
	var pos = _try_place(zone, w, d)
	if pos == null: return
	var bld := Node3D.new()
	bld.position = pos
	bld.rotation_degrees.y = _random_rotation()
	parent.add_child(bld)
	# Ground floor
	var f1 := CSGBox3D.new()
	f1.size = Vector3(w, 3.0, d)
	f1.position = Vector3(0, 1.5, 0)
	f1.material = _make_mat(VillageColors.STONE)
	f1.use_collision = true
	bld.add_child(f1)
	# Upper floor (slightly wider)
	var f2 := CSGBox3D.new()
	f2.size = Vector3(w + 0.3, 2.5, d + 0.3)
	f2.position = Vector3(0, 4.25, 0)
	f2.material = _make_mat(VillageColors.WALL_LIGHT)
	f2.use_collision = true
	bld.add_child(f2)
	var roof := CSGMesh3D.new()
	var rm := PrismMesh.new()
	rm.size = Vector3(w + 0.7, 1.5, d + 0.7)
	roof.mesh = rm
	roof.position = Vector3(0, 6.25, 0)
	roof.material = _make_mat(VillageColors.ROOF_DARK)
	bld.add_child(roof)
	var door := CSGBox3D.new()
	door.size = Vector3(0.9, 1.6, 0.1)
	door.position = Vector3(0, 0.8, d / 2.0 + 0.05)
	door.material = _make_mat(VillageColors.DOOR)
	bld.add_child(door)

func build_thatched_hut(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 3.5, 3.5)
	if pos == null: return
	var hut := Node3D.new()
	hut.position = pos
	hut.rotation_degrees.y = _random_rotation()
	parent.add_child(hut)
	var body := CSGCylinder3D.new()
	body.radius = 1.5
	body.height = 2.5
	body.sides = 8
	body.position = Vector3(0, 1.25, 0)
	body.material = _make_mat(VillageColors.WALL_DARK)
	body.use_collision = true
	hut.add_child(body)
	var roof := CSGCylinder3D.new()
	roof.radius = 2.0
	roof.height = 2.0
	roof.sides = 8
	roof.cone = true
	roof.position = Vector3(0, 3.5, 0)
	roof.material = _make_mat(VillageColors.THATCH)
	hut.add_child(roof)
	var door := CSGBox3D.new()
	door.size = Vector3(0.7, 1.3, 0.1)
	door.position = Vector3(0, 0.65, 1.55)
	door.material = _make_mat(VillageColors.DOOR)
	hut.add_child(door)

func build_row_house(parent: Node3D, zone: Rect2) -> void:
	var w := 8.0
	var d := 4.0
	var pos = _try_place(zone, w, d)
	if pos == null: return
	var bld := Node3D.new()
	bld.position = pos
	bld.rotation_degrees.y = _random_rotation()
	parent.add_child(bld)
	# 3 connected units
	for i in range(3):
		var ox := -2.7 + i * 2.7
		var wc: Color = VillageColors.WALL_COLORS[i % VillageColors.WALL_COLORS.size()]
		var unit := CSGBox3D.new()
		unit.size = Vector3(2.5, 3.0, d)
		unit.position = Vector3(ox, 1.5, 0)
		unit.material = _make_mat(wc)
		unit.use_collision = true
		bld.add_child(unit)
		var dr := CSGBox3D.new()
		dr.size = Vector3(0.7, 1.3, 0.1)
		dr.position = Vector3(ox, 0.65, d / 2.0 + 0.05)
		dr.material = _make_mat(VillageColors.DOOR)
		bld.add_child(dr)
	var roof := CSGMesh3D.new()
	var rm := PrismMesh.new()
	rm.size = Vector3(w + 0.4, 1.5, d + 0.4)
	roof.mesh = rm
	roof.position = Vector3(0, 3.75, 0)
	roof.material = _make_mat(VillageColors.ROOF_RED)
	bld.add_child(roof)

func build_stone_cottage(parent: Node3D, zone: Rect2) -> void:
	var w := ctx.rng.randf_range(3.5, 4.5)
	var d := ctx.rng.randf_range(3.5, 4.5)
	var pos = _try_place(zone, w, d)
	if pos == null: return
	var h := 2.8
	var bld := _build_simple_building(parent, pos, _random_rotation(), w, h, d, VillageColors.STONE, VillageColors.ROOF_BROWN)
	var chimney := CSGBox3D.new()
	chimney.size = Vector3(0.5, 1.8, 0.5)
	chimney.position = Vector3(w * 0.3, h + 1.2, 0)
	chimney.material = _make_mat(VillageColors.STONE_DARK)
	bld.add_child(chimney)

func build_attic_house(parent: Node3D, zone: Rect2) -> void:
	var w := ctx.rng.randf_range(4.0, 5.0)
	var d := ctx.rng.randf_range(4.0, 5.5)
	var pos = _try_place(zone, w, d)
	if pos == null: return
	var bld := Node3D.new()
	bld.position = pos
	bld.rotation_degrees.y = _random_rotation()
	parent.add_child(bld)
	var walls := CSGBox3D.new()
	walls.size = Vector3(w, 3.0, d)
	walls.position = Vector3(0, 1.5, 0)
	walls.material = _make_mat(VillageColors.WALL_LIGHT)
	walls.use_collision = true
	bld.add_child(walls)
	# Tall steep roof (attic space)
	var roof := CSGMesh3D.new()
	var rm := PrismMesh.new()
	rm.size = Vector3(w + 0.4, 3.0, d + 0.4)
	roof.mesh = rm
	roof.position = Vector3(0, 4.5, 0)
	roof.material = _make_mat(VillageColors.ROOF_DARK)
	bld.add_child(roof)
	# Small attic window
	var win := CSGBox3D.new()
	win.size = Vector3(0.5, 0.5, 0.1)
	win.position = Vector3(0, 4.0, d / 2.0 + 0.25)
	win.material = _make_mat(VillageColors.GLASS)
	bld.add_child(win)
	var door := CSGBox3D.new()
	door.size = Vector3(0.8, 1.4, 0.1)
	door.position = Vector3(0, 0.7, d / 2.0 + 0.05)
	door.material = _make_mat(VillageColors.DOOR)
	bld.add_child(door)

func build_balcony_house(parent: Node3D, zone: Rect2) -> void:
	var w := ctx.rng.randf_range(4.0, 5.0)
	var d := ctx.rng.randf_range(4.0, 5.0)
	var pos = _try_place(zone, w, d)
	if pos == null: return
	var bld := _build_simple_building(parent, pos, _random_rotation(), w, 3.5, d, VillageColors.WALL_WHITE, VillageColors.ROOF_RED)
	# Balcony
	var balc := CSGBox3D.new()
	balc.size = Vector3(w * 0.6, 0.1, 1.0)
	balc.position = Vector3(0, 2.5, d / 2.0 + 0.5)
	balc.material = _make_mat(VillageColors.WOOD)
	bld.add_child(balc)
	# Balcony railing
	var rail := CSGBox3D.new()
	rail.size = Vector3(w * 0.6, 0.5, 0.06)
	rail.position = Vector3(0, 2.85, d / 2.0 + 0.97)
	rail.material = _make_mat(VillageColors.WOOD)
	bld.add_child(rail)

func build_corner_house(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 6.0, 6.0)
	if pos == null: return
	var bld := Node3D.new()
	bld.position = pos
	bld.rotation_degrees.y = _random_rotation()
	parent.add_child(bld)
	# L-shaped: main + wing
	var main := CSGBox3D.new()
	main.size = Vector3(4.0, 3.0, 5.0)
	main.position = Vector3(-1.0, 1.5, 0)
	main.material = _make_mat(VillageColors.WALL_LIGHT)
	main.use_collision = true
	bld.add_child(main)
	var wing := CSGBox3D.new()
	wing.size = Vector3(3.0, 3.0, 3.0)
	wing.position = Vector3(2.0, 1.5, -1.0)
	wing.material = _make_mat(VillageColors.WALL_DARK)
	wing.use_collision = true
	bld.add_child(wing)
	var roof1 := CSGMesh3D.new()
	var rm1 := PrismMesh.new()
	rm1.size = Vector3(4.4, 1.5, 5.4)
	roof1.mesh = rm1
	roof1.position = Vector3(-1.0, 3.75, 0)
	roof1.material = _make_mat(VillageColors.ROOF_BROWN)
	bld.add_child(roof1)
	var roof2 := CSGMesh3D.new()
	var rm2 := PrismMesh.new()
	rm2.size = Vector3(3.4, 1.5, 3.4)
	roof2.mesh = rm2
	roof2.position = Vector3(2.0, 3.75, -1.0)
	roof2.material = _make_mat(VillageColors.ROOF_BROWN)
	bld.add_child(roof2)
	var door := CSGBox3D.new()
	door.size = Vector3(0.8, 1.4, 0.1)
	door.position = Vector3(-1.0, 0.7, 2.55)
	door.material = _make_mat(VillageColors.DOOR)
	bld.add_child(door)

func build_plaster_house(parent: Node3D, zone: Rect2) -> void:
	var w := ctx.rng.randf_range(3.5, 4.5)
	var d := ctx.rng.randf_range(3.5, 5.0)
	var pos = _try_place(zone, w, d)
	if pos == null: return
	var h := ctx.rng.randf_range(2.8, 3.5)
	var bld := _build_simple_building(parent, pos, _random_rotation(), w, h, d, VillageColors.PLASTER, VillageColors.ROOF_RED)
	# Wood beam trim
	var beam := CSGBox3D.new()
	beam.size = Vector3(w + 0.1, 0.1, 0.15)
	beam.position = Vector3(0, h * 0.5, d / 2.0 + 0.05)
	beam.material = _make_mat(VillageColors.WOOD)
	bld.add_child(beam)

func build_dormitory(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 10.0, 6.0)
	if pos == null: return
	var bld := Node3D.new()
	bld.position = pos
	bld.rotation_degrees.y = _random_rotation()
	parent.add_child(bld)
	var body := CSGBox3D.new()
	body.size = Vector3(9.0, 3.5, 5.0)
	body.position = Vector3(0, 1.75, 0)
	body.material = _make_mat(VillageColors.WALL_DARK)
	body.use_collision = true
	bld.add_child(body)
	var roof := CSGMesh3D.new()
	var rm := PrismMesh.new()
	rm.size = Vector3(9.5, 1.8, 5.5)
	roof.mesh = rm
	roof.position = Vector3(0, 4.4, 0)
	roof.material = _make_mat(VillageColors.ROOF_BROWN)
	bld.add_child(roof)
	# Multiple doors
	for i in range(3):
		var dr := CSGBox3D.new()
		dr.size = Vector3(0.8, 1.4, 0.1)
		dr.position = Vector3(-3.0 + i * 3.0, 0.7, 2.55)
		dr.material = _make_mat(VillageColors.DOOR)
		bld.add_child(dr)

func build_hovel(parent: Node3D, zone: Rect2) -> void:
	var w := ctx.rng.randf_range(2.5, 3.0)
	var d := ctx.rng.randf_range(2.5, 3.0)
	var pos = _try_place(zone, w, d)
	if pos == null: return
	var h := 2.0
	_build_simple_building(parent, pos, _random_rotation(), w, h, d, VillageColors.WALL_DARK, VillageColors.THATCH)

func build_woodcutter_cabin(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 4.5, 4.0)
	if pos == null: return
	var bld := _build_simple_building(parent, pos, _random_rotation(), 4.0, 2.8, 3.5, VillageColors.WOOD, VillageColors.ROOF_DARK)
	# Log pile beside
	var logs := CSGBox3D.new()
	logs.size = Vector3(1.5, 0.8, 0.8)
	logs.position = Vector3(2.5, 0.4, 0)
	logs.material = _make_mat(VillageColors.WOOD)
	bld.add_child(logs)
